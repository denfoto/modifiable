--[=[ @m_config
	The config module of @Modifiable

	#() = Condition
	#(% %) = Condition from import
	$() = Parameter
]=]

local extensionStates = {
	-- Structure matrix: [#()?.. name, type, description]
	"#(%m_dependencies%/http : true)Enable http requests", "boolean", "Determines whether modifiable can acces optional dependencies (url: https://raw.githubusercontent.com/denfoto/modifiable)";

	"#(extensionStates/1 : true)Enable super / subscript", "boolean", "Determines whether super / subscript mappings can be accessed";

	"#(extensionStates/1 : true)Enable the Modifiable dictionary", "Determines whether the modifiable dictionary is active";

	"#(extensionStates/1 : true)Enable UIPaint", "boolean", "If enabled, UIPaint will be accesable inside modifiable";
}

local appearanceStates = {
	-- Structure matrix: [#()?.. name, type, description]
	"Editor font", "Enum.Font", "";

	"Enable fluid animations", "boolean", "";

	"Enable sounds", "boolean", "";

	"#(appearanceStates/2 : true)Fluid animation Speed", "slider$(0-10)", "";
}

local generalStates = {
	-- Structure matrix: [#()?.. name, type, description]
	"Runtime behavior", "option$(\"Ignore\" | \"Restart\")", "Determines the behavior at runtime";

	"Auto-save enabled", "boolean", "If enabled, modifiable will save the current file at a fixed interval";

	"Auto-save interval", "number$(5-60)", "Auto-save interval in minutes";
}

local states = {
	generalStates = generalStates,
	extensionStates = extensionStates,
	appearanceStates = appearanceStates,
}

return states