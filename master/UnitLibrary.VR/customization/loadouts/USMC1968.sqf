//AUTHOR: ParaffinOil
//
//[this, "USMC1968_PL"] call FNC_GearScript;
//[this, "USMC1968_PltSgt"] call FNC_GearScript;
//[this, "USMC1968_RTO"] call FNC_GearScript;
//[this, "USMC1968_FO"] call FNC_GearScript;
//[this, "USMC1968_MD"] call FNC_GearScript;
//[this, "USMC1968_SL"] call FNC_GearScript;
//[this, "USMC1968_TL"] call FNC_GearScript;
//[this, "USMC1968_MG"] call FNC_GearScript;
//[this, "USMC1968_MGA"] call FNC_GearScript;
//[this, "USMC1968_RIF"] call FNC_GearScript;
//[this, "USMC1968_GREN"] call FNC_GearScript;
//[this, "USMC1968_MARKS"] call FNC_GearScript;
//[this, "USMC1968_HELI"] call FNC_GearScript;
//[this, "USMC1968_HELICREW"] call FNC_GearScript;
//[this, "USMC1968_ArtyOfficer"] call FNC_GearScript;
//[this, "USMC1968_Arty"] call FNC_GearScript;


#define package "USMC1968_"

SET_GROUP(uniform)
	["cwr3_b_uniform_og107_rolled_usmc","cwr3_b_uniform_og107_usmc"] call FNC_AddItemRandom;
	["cwr3_b_headgear_m1_olive"] call FNC_AddItem;
END_GROUP;
	
SET_GROUP(IFAK)
	["ACE_elasticBandage", 3, "uniform"] call FNC_AddItem;
	["ACE_packingBandage", 3, "uniform"] call FNC_AddItem;
	["ACE_morphine", 1, "uniform"] call FNC_AddItem;
	["ACE_epinephrine", 1, "uniform"] call FNC_AddItem;
	["ACE_tourniquet", 1, "uniform"] call FNC_AddItem;
	["cigs_lucky_strike_cigpack", 1, "uniform"] call FNC_AddItem;
	["cigs_lighter", 1, "uniform"] call FNC_AddItem;
END_GROUP;
	
SET_GROUP(items)
	["ItemMap"] call FNC_AddItem;
	["ItemCompass"] call FNC_AddItem;
	["ItemWatch"] call FNC_AddItem;
	["ACE_Canteen", 1] call FNC_AddItem;
	//["ACE_earplugs"] call FNC_AddItem;
	//["ACE_MapTools"] call FNC_AddItem;
END_GROUP;
	
	
case (package + "PL"): {
	

	["cwr3_b_vest_flak_alice_officer_mc"] call FNC_AddItem;  //Vest
	ADD_GROUP(uniform);
	ADD_GROUP(IFAK);
	ADD_GROUP(items);
	
	
	["SmokeShell", 2,"vest"] call FNC_AddItem; //White smoke
	["CUP_HandGrenade_M67", 2,"vest"] call FNC_AddItem; //Frag grenade

	["CUP_30Rnd_556x45_Stanag", 12,"vest"] call FNC_AddItem; //Magazines
	["CUP_arifle_M16A1"] call FNC_AddItem; //Primary rifle
	
	["CUP_7Rnd_45ACP_1911", 4,"vest"] call FNC_AddItem; //Magazines
	["CUP_hgun_Colt1911"] call FNC_AddItem; //Sidearm

};

case (package + "PltSgt"): {
	

	["cwr3_b_vest_flak_alice_light_mc"] call FNC_AddItem;  //Vest
	ADD_GROUP(uniform);
	ADD_GROUP(IFAK);
	ADD_GROUP(items);
	
	
	["SmokeShell", 2,"vest"] call FNC_AddItem; //White smoke
	["CUP_HandGrenade_M67", 8,"vest"] call FNC_AddItem; //Frag grenade

	["fow_5Rnd_12G_Pellets", 16,"vest"] call FNC_AddItem; //Magazines
	["fow_w_ithaca37"] call FNC_AddItem; //Primary rifle
	
	["CUP_7Rnd_45ACP_1911", 4,"vest"] call FNC_AddItem; //Magazines
	["CUP_hgun_Colt1911"] call FNC_AddItem; //Sidearm
	

};

case (package + "RTO"): {
	

	["cwr3_b_vest_flak_alice_light_mc"] call FNC_AddItem;  //Vest
	["cwr3_b_backpack_radio"] call FNC_AddItem;  //Radio Pack
	ADD_GROUP(uniform);
	ADD_GROUP(IFAK);
	ADD_GROUP(items);
	
	
	["SmokeShell", 2,"vest"] call FNC_AddItem; //White smoke
	["CUP_HandGrenade_M67", 2,"vest"] call FNC_AddItem; //Frag grenade

	["CUP_30Rnd_556x45_Stanag", 12,"vest"] call FNC_AddItem; //Magazines
	["CUP_arifle_M16A1"] call FNC_AddItem; //Primary rifle
	
	["ACRE_PRC77", 1,"backpack"] call FNC_AddItem; //Radio

	

};

case (package + "FO"): {
	


	["cwr3_b_vest_flak_alice_light_mc"] call FNC_AddItem;  //Vest
	["cwr3_b_backpack_radio"] call FNC_AddItem;  //Radio Pack
	ADD_GROUP(uniform);
	ADD_GROUP(IFAK);
	ADD_GROUP(items);
	
	
	["SmokeShell", 2,"vest"] call FNC_AddItem; //White smoke
	["CUP_HandGrenade_M67", 2,"vest"] call FNC_AddItem; //Frag grenade

	["CUP_30Rnd_556x45_Stanag", 12,"vest"] call FNC_AddItem; //Magazines
	["CUP_arifle_M16A1"] call FNC_AddItem; //Primary rifle
	
	["ACRE_PRC77", 1,"backpack"] call FNC_AddItem; //Radio
	

};

case (package + "MD"): {
	

	_unit call FNC_defineMedic;
	["cwr3_b_backpack_m5_medic_empty"] call FNC_AddItem;
	["cwr3_b_vest_flak_alice_light_mc"] call FNC_AddItem;  //Vest
	ADD_GROUP(uniform);
	ADD_GROUP(IFAK);
	ADD_GROUP(items);
	
	["SmokeShell", 4] call FNC_AddItem; //White smoke
	
	["CUP_30Rnd_556x45_Stanag", 12,"vest"] call FNC_AddItem; //Magazines
	
	["CUP_arifle_M16A1"] call FNC_AddItem; // Primary rifle
	
	//Extra Medic Supplies
	["ACE_elasticBandage", 20, "backpack"] call FNC_AddItem;
	["ACE_packingBandage", 25, "backpack"] call FNC_AddItem;
	["ACE_morphine", 8, "backpack"] call FNC_AddItem;
	["ACE_epinephrine", 8, "backpack"] call FNC_AddItem;
	["ACE_tourniquet", 4, "backpack"] call FNC_AddItem;
	["ACE_splint", 5, "backpack"] call FNC_AddItem;
	["ACE_bloodIV_250", 4, "backpack"] call FNC_AddItem;
	["ACE_bloodIV_500", 4, "backpack"] call FNC_AddItem;
	["ACE_bloodIV", 2, "backpack"] call FNC_AddItem;
	["ACE_personalAidKit", 2, "backpack"] call FNC_AddItem;
	
	

};

case (package + "SL"): {
	


	["cwr3_b_vest_flak_alice_ar_mc"] call FNC_AddItem;  //Vest
	ADD_GROUP(uniform);
	ADD_GROUP(IFAK);
	ADD_GROUP(items);
	
	
	["SmokeShell", 2,"vest"] call FNC_AddItem; //White smoke
	["CUP_HandGrenade_M67", 2,"vest"] call FNC_AddItem; //Frag grenade

	["CUP_30Rnd_556x45_Stanag", 12,"vest"] call FNC_AddItem; //Magazines
	["CUP_arifle_M16A1"] call FNC_AddItem; //Primary rifle
	
	

};

case (package + "TL"): {
	


	["cwr3_b_vest_flak_alice_ar_mc"] call FNC_AddItem;  //Vest
	ADD_GROUP(uniform);
	ADD_GROUP(IFAK);
	ADD_GROUP(items);
	
	
	["SmokeShell", 2,"vest"] call FNC_AddItem; //White smoke
	["CUP_HandGrenade_M67", 2,"vest"] call FNC_AddItem; //Frag grenade

	["CUP_30Rnd_556x45_Stanag", 12,"vest"] call FNC_AddItem; //Magazines
	["CUP_arifle_M16A1"] call FNC_AddItem; //Primary rifle
	
	

};

case (package + "MG"): {
	

	["cwr3_b_backpack_alice"] call FNC_AddItem;
	["cwr3_b_vest_flak_alice_mg_mc"] call FNC_AddItem;  //Vest
	ADD_GROUP(uniform);
	ADD_GROUP(IFAK);
	ADD_GROUP(items);
	
	
	["SmokeShell", 2,"vest"] call FNC_AddItem; //White smoke
	["CUP_HandGrenade_M67", 2,"vest"] call FNC_AddItem; //Frag grenade

	["CUP_100Rnd_TE4_LRT4_Green_Tracer_762x51_Belt_M", 1,"vest"] call FNC_AddItem; //Magazines
	["CUP_lmg_M60"] call FNC_AddItem; //Primary rifle
	["CUP_100Rnd_TE4_LRT4_Green_Tracer_762x51_Belt_M", 3,"backpack"] call FNC_AddItem; //Magazines
	//["ACE_SpareBarrel", 1] call FNC_AddItem;  // Spare Barrel
	

};

case (package + "MGA"): {
	

	["cwr3_b_backpack_alice"] call FNC_AddItem;
	["cwr3_b_vest_flak_alice_etool_mc"] call FNC_AddItem;  //Vest
	ADD_GROUP(uniform);
	ADD_GROUP(IFAK);
	ADD_GROUP(items);
	
	
	["SmokeShell", 2,"vest"] call FNC_AddItem; //White smoke
	["CUP_HandGrenade_M67", 2,"vest"] call FNC_AddItem; //Frag grenade

	["CUP_30Rnd_556x45_Stanag", 12,"vest"] call FNC_AddItem; //Magazines
	["CUP_arifle_M16A1"] call FNC_AddItem; //Primary rifle
	["CUP_100Rnd_TE4_LRT4_Green_Tracer_762x51_Belt_M", 3,"backpack"] call FNC_AddItem; //Magazines
	["ACE_SpareBarrel", 1,"backpack"] call FNC_AddItem;  // Spare Barrel
	

};

case (package + "RIF"): {
	


	["cwr3_b_vest_flak_alice_rifleman_mc"] call FNC_AddItem;  //Vest
	ADD_GROUP(uniform);
	ADD_GROUP(IFAK);
	ADD_GROUP(items);
	
	
	["SmokeShell", 2,"vest"] call FNC_AddItem; //White smoke
	["CUP_HandGrenade_M67", 2,"vest"] call FNC_AddItem; //Frag grenade

	["CUP_30Rnd_556x45_Stanag", 12,"vest"] call FNC_AddItem; //Magazines
	["CUP_arifle_M16A1"] call FNC_AddItem; //Primary rifle
	
	

};

case (package + "GREN"): {
	

	["cwr3_b_backpack_alice"] call FNC_AddItem;
	["cwr3_b_vest_flak_alice_grenadier_mc"] call FNC_AddItem;  //Vest
	ADD_GROUP(uniform);
	ADD_GROUP(IFAK);
	ADD_GROUP(items);
	
	
	["SmokeShell", 2,"vest"] call FNC_AddItem; //White smoke
	["1Rnd_HE_Grenade_shell", 16,"vest"] call FNC_AddItem; //Frag grenade
	["CUP_glaunch_M79"] call FNC_AddItem; //Primary launcher
	
	["CUP_7Rnd_45ACP_1911", 4,"vest"] call FNC_AddItem; //Magazines
	["CUP_hgun_Colt1911"] call FNC_AddItem; //Sidearm
	
	["CUP_arifle_M16A1", 1,"backpack"] call FNC_AddItem; //Backup rifle
	["CUP_30Rnd_556x45_Stanag", 12,"backpack"] call FNC_AddItem; //Magazines	
	

};

case (package + "MARKS"): {
	


	["cwr3_b_vest_flak_alice_rifleman_mc"] call FNC_AddItem;  //Vest
	["cwr3_b_uniform_og107_rolled_usmc"] call FNC_AddItem;
	["cwr3_b_headgear_cap_m81_usmc_olive"] call FNC_AddItem;
	ADD_GROUP(IFAK);
	ADD_GROUP(items);
	
	
	["SmokeShell", 2,"vest"] call FNC_AddItem; //White smoke
	["CUP_HandGrenade_M67", 2,"vest"] call FNC_AddItem; //Frag grenade

	["CUP_20Rnd_762x51_DMR", 18,"vest"] call FNC_AddItem; //Magazines
	["CUP_srifle_M21"] call FNC_AddItem; //Primary rifle
	["CUP_optic_artel_m14"] call FNC_AddItem; // Weapon Sight	
	

};

case (package + "HELI"): {
	


	["cwr3_b_vest_pilot"] call FNC_AddItem;  //Vest
	["cwr3_b_uniform_pilot"] call FNC_AddItem;
	["cwr3_b_headgear_pilot"] call FNC_AddItem;
	["fow_g_gloves1"] call FNC_AddItem;
	["cwr3_b_backpack_radio"] call FNC_AddItem;  //Radio Pack
	ADD_GROUP(IFAK);
	ADD_GROUP(items);
	
	
	["SmokeShell", 2,"vest"] call FNC_AddItem; //White smoke
	["CUP_7Rnd_45ACP_1911", 4,"vest"] call FNC_AddItem; //Magazines
	["CUP_hgun_Colt1911"] call FNC_AddItem; //Sidearm

	["CUP_30Rnd_556x45_Stanag", 2,"vest"] call FNC_AddItem; //Magazines
	["cwr3_arifle_xm177e2"] call FNC_AddItem; //Primary rifle
	
	["ACRE_PRC77", 1,"backpack"] call FNC_AddItem; //Radio
	

};

case (package + "HELICREW"): {
	


	["cwr3_b_vest_pilot"] call FNC_AddItem;  //Vest
	["cwr3_b_uniform_pilot"] call FNC_AddItem;
	["cwr3_b_headgear_pilot"] call FNC_AddItem;
	["fow_g_gloves1"] call FNC_AddItem;
	ADD_GROUP(IFAK);
	ADD_GROUP(items);
	
	
	["SmokeShell", 2,"vest"] call FNC_AddItem; //White smoke
	["CUP_7Rnd_45ACP_1911", 4,"vest"] call FNC_AddItem; //Magazines
	["CUP_hgun_Colt1911"] call FNC_AddItem; //Sidearm

	["CUP_30Rnd_556x45_Stanag", 2,"vest"] call FNC_AddItem; //Magazines
	["cwr3_arifle_xm177e2"] call FNC_AddItem; //Primary rifle
	
	

};

case (package + "ArtyOfficer"): {
	


	["cwr3_b_vest_alice_crew"] call FNC_AddItem;  //Vest
	["cwr3_b_uniform_og107_tee_usmc"] call FNC_AddItem;
	["cwr3_b_headgear_cap_m81_usmc_olive"] call FNC_AddItem;
	["fow_g_gloves4"] call FNC_AddItem;
	["cwr3_b_backpack_radio"] call FNC_AddItem;  //Radio Pack
	ADD_GROUP(IFAK);
	ADD_GROUP(items);
	["ACE_artilleryTable"] call FNC_AddItem;
	["ACE_PlottingBoard"] call FNC_AddItem;
	["ACE_MapTools"] call FNC_AddItem;
	["acex_intelitems_notepad"] call FNC_AddItem;
	
	
	["CUP_7Rnd_45ACP_1911", 4,"vest"] call FNC_AddItem; //Magazines
	["CUP_hgun_Colt1911"] call FNC_AddItem; //Sidearm
	["ACRE_PRC77", 1,"backpack"] call FNC_AddItem; //Radio
	

};

case (package + "Arty"): {
	



	["cwr3_b_vest_alice_crew"] call FNC_AddItem;  //Vest
	["cwr3_b_uniform_og107_tee_usmc"] call FNC_AddItem;
	["cwr3_b_headgear_cap_m81_usmc_olive"] call FNC_AddItem;
	["fow_g_gloves1"] call FNC_AddItem;
	["cwr3_i_backpack"] call FNC_AddItem;
	ADD_GROUP(IFAK);
	ADD_GROUP(items);
	["ACE_artilleryTable"] call FNC_AddItem;
	["ACE_PlottingBoard"] call FNC_AddItem;
	["ACE_MapTools"] call FNC_AddItem;
	["acex_intelitems_notepad"] call FNC_AddItem;
	

};


