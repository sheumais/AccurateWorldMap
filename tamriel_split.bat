@echo off
setlocal enabledelayedexpansion

rem Usage: tamriel_split.bat input.png [output_folder]
rem Needs: magick (ImageMagick) and nvtt_export (NVIDIA Texture Tools) on PATH,
rem        and eso_format.dpf in the same folder as this script.

set "INPUT=%~1"
set "OUT=%~2"
if "%INPUT%"=="" (
    echo Usage: %~nx0 input.png [output_folder]
    exit /b 1
)
if "%OUT%"=="" set "OUT=%~dp1dds_out"

rem Full path to nvtt_export.exe. Edit this if NVIDIA Texture Tools is installed elsewhere.
set "NVTT=C:\Program Files\NVIDIA Corporation\NVIDIA Texture Tools\nvtt_export.exe"
if not exist "%NVTT%" (
    echo Could not find nvtt_export.exe at:
    echo   %NVTT%
    echo Edit the NVTT line near the top of this script to point to it.
    exit /b 1
)

set "TILE=2176"
set "TMP_DIR=%TEMP%\tamriel_tiles"

rem Read the export options from the .dpf file (first line)
set /p NVOPTS=<"%~dp0eso_format.dpf"

if not exist "%OUT%" mkdir "%OUT%"
if not exist "%TMP_DIR%" mkdir "%TMP_DIR%"

set N=0
for /L %%R in (0,1,3) do (
    for /L %%C in (0,1,3) do (
        set /a N+=1
        set /a X=%%C*%TILE%
        set /a Y=%%R*%TILE%
        echo Tamriel_!N!  [col %%C, row %%R]
        magick "%INPUT%" -crop %TILE%x%TILE%+!X!+!Y! +repage "%TMP_DIR%\Tamriel_!N!.png"
        if errorlevel 1 ( echo magick failed & exit /b 1 )
        "%NVTT%" %NVOPTS% -o "%OUT%\Tamriel_!N!.dds" "%TMP_DIR%\Tamriel_!N!.png"
        if errorlevel 1 ( echo nvtt_export failed & exit /b 1 )
    )
)

rmdir /s /q "%TMP_DIR%"
echo Done. Output in %OUT%
endlocal
