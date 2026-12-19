local LAM = LibAddonMenu2
local LMT = LibMapThemer
local theme = LMT:CreateTheme(_G["AccurateWorldMap"])

local panelName, panelData = theme:GetLAMPanelData()

--Indents
local idnt = "    "
--Options
local optionsData = {
   {
      type = "header",
      name = GetString(ACCURATEWORLDMAP_SETTINGS_HEADER_OPTIONS),
      width = "full",
   },
   {
      type = "checkbox",
      name = GetString(ACCURATEWORLDMAP_SETTINGS_AURBIS_NAMES),
      tooltip = GetString(ACCURATEWORLDMAP_SETTINGS_AURBIS_NAMES_TOOLTIP),
      getFunc = function ( ) return theme:GetOptions().aurbisZoneNames end,
      setFunc = function (value) theme:GetOptions().aurbisZoneNames = value end
   },
   {
      type = "checkbox",
      name = GetString(ACCURATEWORLDMAP_SETTINGS_TAMRIEL_NAMES),
      tooltip = GetString(ACCURATEWORLDMAP_SETTINGS_TAMRIEL_NAMES_TOOLTIP),
      getFunc = function ( ) return theme:GetOptions().tamrielZoneNames end,
      setFunc = function ( value ) theme:GetOptions().tamrielZoneNames = value end
   },
   {
      type = "checkbox",
      name = GetString(ACCURATEWORLDMAP_SETTINGS_STORY_INDEXES),
      tooltip = GetString(ACCURATEWORLDMAP_SETTINGS_STORY_INDEXES_TOOLTIP),
      disabled = function ( ) return not theme:GetOptions().tamrielZoneNames end,
      getFunc = function ( ) return theme:GetOptions().storyIndexes end,
      setFunc = function (value) theme:GetOptions().storyIndexes = value end
   },
   {
      type = "checkbox",
      name = GetString(ACCURATEWORLDMAP_SETTINGS_RENAMES),
      tooltip = GetString(ACCURATEWORLDMAP_SETTINGS_RENAMES_TOOLTIP),
      getFunc = function ( ) return theme:GetOptions().renames end,
      setFunc = function (value) theme:GetOptions().renames = value end
   },
   {
      type = "checkbox",
      name = GetString(ACCURATEWORLDMAP_SETTINGS_DESCRIPTIONS),
      tooltip = GetString(ACCURATEWORLDMAP_SETTINGS_DESCRIPTIONS_TOOLTIP),
      getFunc = function ( ) return theme:GetOptions().mapDescriptions end,
      setFunc = function (value) theme:GetOptions().mapDescriptions = value end
   },
   -- {
   --    type = "checkbox",
   --    name = "Show Zone Hover Fades",
   --    tooltip = "Show a fade when hovering over the map",
   --    getFunc = function ( ) return theme:GetOptions().hoverFadeEffect end,
   --    setFunc = function (value) theme:GetOptions().hoverFadeEffect = value end
   -- },
   {
      type = "checkbox",
      name = GetString(ACCURATEWORLDMAP_SETTINGS_POI_GLOW),
      tooltip = GetString(ACCURATEWORLDMAP_SETTINGS_POI_GLOW_TOOLTIP),
      getFunc = function ( ) return theme:GetOptions().disablePoiGlow end,
      setFunc = function (value) theme:GetOptions().disablePoiGlow = value end
   },

   -- {
   --    type = "checkbox",
   --    name = "Show All Pois",
   --    warning = "Disable to use below options",
   --    tooltip = "Shows all pins that are on the Tamriel map (default settings)",
   --    getFunc = function ( ) return theme:GetOptions().showAllPois end,
   --    setFunc = function (value) theme:GetOptions().showAllPois = value end
   -- },
   {
      type = "header",
      name = GetString(ACCURATEWORLDMAP_SETTINGS_HEADER_POI_VISIBILITY),
      width = "full",
   },
   {
      type = "checkbox",
      name = idnt..GetString(ACCURATEWORLDMAP_SETTINGS_MAJOR_SETTLEMENTS),
      tooltip = GetString(ACCURATEWORLDMAP_SETTINGS_MAJOR_SETTLEMENTS_TOOLTIP),
      -- disabled = function ( ) return theme:GetOptions().showAllPois end,
      getFunc = function ( ) return theme:GetOptions().pois.majorSettlements end,
      setFunc = function (value) theme:GetOptions().pois.majorSettlements = value end,
   },
   {
      type = "checkbox",
      name = idnt..GetString(ACCURATEWORLDMAP_SETTINGS_GUILD_SHRINES),
      tooltip = GetString(ACCURATEWORLDMAP_SETTINGS_GUILD_SHRINES_TOOLTIP),
      -- disabled = function ( ) return theme:GetOptions().showAllPois end,
      getFunc = function ( ) return theme:GetOptions().pois.guildShrines end,
      setFunc = function (value) theme:GetOptions().pois.guildShrines = value end,
   },
}

EVENT_MANAGER:RegisterForEvent(theme:GetName(), EVENT_ADD_ON_LOADED, function (_, addonName)
   if (addonName ~= theme:GetName()) then return end
   EVENT_MANAGER:UnregisterForEvent(addonName, EVENT_ADD_ON_LOADED)
   LAM:RegisterAddonPanel(panelName, panelData)
   LAM:RegisterOptionControls(panelName, optionsData)
   theme:Enable()
end)