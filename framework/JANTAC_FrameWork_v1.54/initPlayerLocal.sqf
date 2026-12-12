_ret = [false] call acre_api_fnc_setSpectator;
enableSentences false;
player disableConversation true;
player setSpeaker "NoVoice";

// Hide join/leave system messages (connecting, connected, disconnected, modified data file).
// Turn it off with FW_HideJoinMessages = false; in customization\settings.sqf. Needs nothing from the framework.
addMissionEventHandler ["HandleChatMessage", {
	params ["_channel", "", "", "_text"];
	if (_channel != 16 || {!(missionNamespace getVariable ["FW_HideJoinMessages", true])}) exitWith { false }; // 16 = system channel
	private _hide = [" connecting", " connected", " disconnected", "uses modified data file"];
	(_hide findIf { (_text find _x) > -1 }) > -1
}];
