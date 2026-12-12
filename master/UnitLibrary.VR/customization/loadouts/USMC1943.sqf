//AUTHOR: Cyber Steven
//
//[this, "USMC_RIF"] call FNC_GearScript;
//[this, "USMC_SL"] call FNC_GearScript;
//[this, "USMC_TL"] call FNC_GearScript;
//[this, "USMC_AAR"] call FNC_GearScript;
//[this, "USMC_AR"] call FNC_GearScript;
//[this, "USMC_MED"] call FNC_GearScript;
//[this, "USMC_RTO"] call FNC_GearScript;
//[this, "USMC_TANK"] call FNC_GearScript;
//[this, "USMC_PIL"] call FNC_GearScript;

#define package "USMC_"

SET_GROUP(uniform)
	["fow_u_usmc_p41_01_private"] call FNC_AddItem;
	["fow_b_usmc_m1928_02"] call FNC_AddItem;

END_GROUP;
	
SET_GROUP(uniitems)
	["ACE_EarPlugs", 1, "uniform"] call FNC_AddItem;
	["cigs_lighter", 1, "uniform"] call FNC_AddItem;
	["cigs_lucky_strike_cigpack", 1, "uniform"] call FNC_AddItem;
	["cigs_crayons_crayonpack", 1, "uniform"] call FNC_AddItem;
	["ACE_elasticBandage", 8, "uniform"] call FNC_AddItem;
	["ACE_packingBandage", 8, "uniform"] call FNC_AddItem;
	["ACE_morphine", 1, "vest"] call FNC_AddItem;
	["ACE_epinephrine", 1, "vest"] call FNC_AddItem;
	["ACE_tourniquet", 1, "vest"] call FNC_AddItem;
	["ItemMap"] call FNC_AddItem;
	["ItemCompass"] call FNC_AddItem;
	["ItemWatch"] call FNC_AddItem;
	["ACE_earplugs"] call FNC_AddItem;
END_GROUP;

case (package + "RIF"): { //USMCRifleman
	
	ADD_GROUP(uniform);
	ADD_GROUP(uniitems);
	
	["fow_h_us_m1_net"] call FNC_AddItem; //Helmet
	["fow_v_us_ab_garand"] call FNC_AddItem;
	
	["fow_e_mk2",2,"vest"] call FNC_AddItem; //Frag Grenade
	["SmokeShell",1,"vest"] call FNC_AddItem; //Smoke Grenade
	
	["fow_8Rnd_762x63",1,"uniform"] call FNC_AddItem; //Magazines
	["fow_8Rnd_762x63",12,"vest"] call FNC_AddItem; //Magazines
	
	["fow_w_m1_garand"] call FNC_AddItem; //Primary Rifle
	
};

case (package + "SL"): { //USMCSL
	
	["Binocular"] call FNC_AddItem;
	
	ADD_GROUP(uniform);
	ADD_GROUP(uniitems);
	
	["fow_h_us_m1_officer"] call FNC_AddItem; //Helmet
	["fow_v_us_ab_carbine_nco"] call FNC_AddItem;
	
	["fow_e_mk2",2,"vest"] call FNC_AddItem; //Frag Grenade
	["SmokeShell",3,"vest"] call FNC_AddItem; //Smoke Grenade
	["SmokeShellRed",1,"vest"] call FNC_AddItem; //Smoke Grenade
	["SmokeShellGreen",1,"vest"] call FNC_AddItem; //Smoke Grenade
	
	["fow_15Rnd_762x33",15,"vest"] call FNC_AddItem; //Magazines
	["fow_7Rnd_45acp",4,"uniform"] call FNC_AddItem; //Magazines
	
	["fow_w_m1_carbine"] call FNC_AddItem; //Primary Rifle
	["fow_w_m1911"] call FNC_AddItem; //Primary Rifle
	
};

case (package + "TL"): { //USMCTL
	
	["Binocular"] call FNC_AddItem;
	
	ADD_GROUP(uniform);
	ADD_GROUP(uniitems);
	
	["fow_h_us_m1_nco"] call FNC_AddItem; //Helmet
	["fow_v_us_ab_carbine_nco"] call FNC_AddItem;
	
	["fow_e_mk2",2,"vest"] call FNC_AddItem; //Frag Grenade
	["SmokeShell",3,"vest"] call FNC_AddItem; //Smoke Grenade
	["SmokeShellRed",1,"vest"] call FNC_AddItem; //Smoke Grenade
	["SmokeShellGreen",1,"vest"] call FNC_AddItem; //Smoke Grenade
	
	["fow_15Rnd_762x33",15,"vest"] call FNC_AddItem; //Magazines
	["fow_7Rnd_45acp",4,"uniform"] call FNC_AddItem; //Magazines
	
	["fow_w_m1_carbine"] call FNC_AddItem; //Primary Rifle
	["fow_w_m1911"] call FNC_AddItem; //Primary Rifle
	
};

case (package + "AAR"): { //USMCAssistantAutorifleman
	
	ADD_GROUP(uniform);
	ADD_GROUP(uniitems);
	
	["fow_h_us_m1_net"] call FNC_AddItem; //Helmet
	["fow_v_us_ab_garand"] call FNC_AddItem;
	
	["fow_e_mk2",2,"vest"] call FNC_AddItem; //Frag Grenade
	["SmokeShell",1,"vest"] call FNC_AddItem; //Smoke Grenade
	
	["fow_8Rnd_762x63",1,"uniform"] call FNC_AddItem; //Magazines
	["fow_8Rnd_762x63",12,"vest"] call FNC_AddItem; //Magazines
	["fow_20Rnd_762x63",4,"backpack"] call FNC_AddItem; //Magazines
	
	["fow_w_m1_garand"] call FNC_AddItem; //Primary Rifle
	
};

case (package + "AR"): { //USMC AutoRifleman
	
	ADD_GROUP(uniform);
	ADD_GROUP(uniitems);
	
	["fow_h_us_m1_net"] call FNC_AddItem; //Helmet
	["fow_v_us_ab_bar"] call FNC_AddItem;
	
	["fow_e_mk2",2,"vest"] call FNC_AddItem; //Frag Grenade
	["SmokeShell",1,"vest"] call FNC_AddItem; //Smoke Grenade
	
	["fow_20Rnd_762x63",6,"vest"] call FNC_AddItem; //Magazines
	["fow_20Rnd_762x63",4,"backpack"] call FNC_AddItem; //Magazines
	
	["fow_w_m1918a2"] call FNC_AddItem; //Primary Rifle
	
};

case (package + "MED"): { //USMC Medic

	_unit call FNC_defineMedic;
	["fow_u_usmc_m41_01_private"] call FNC_AddItem;
	["fow_b_us_m1944"] call FNC_AddItem;
	["fow_h_us_m1_medic"] call FNC_AddItem;
	["fow_v_us_medic"] call FNC_AddItem;
	
	ADD_GROUP(uniitems);
	
	
	["fow_e_mk2",1,"vest"] call FNC_AddItem; //Frag Grenade
	["SmokeShell",1,"vest"] call FNC_AddItem; //Smoke Grenade
	["ACE_tourniquet", 12, "backpack"] call FNC_AddItem;
	["ACE_elasticBandage", 40, "uniform"] call FNC_AddItem;
	["ACE_packingBandage", 50, "uniform"] call FNC_AddItem;
	["ACE_morphine", 8, "backpack"] call FNC_AddItem;
	["ACE_adenosine", 2, "backpack"] call FNC_AddItem;
	["ACE_epinephrine", 8, "backpack"] call FNC_AddItem;
	["ACE_bloodIV_250", 4, "backpack"] call FNC_AddItem;
	["ACE_bloodIV_500", 4, "backpack"] call FNC_AddItem;
	["ACE_plasmaIV_250", 4, "backpack"] call FNC_AddItem;
	["ACE_plasmaIV_500", 4, "backpack"] call FNC_AddItem;
	["ACE_splint", 12, "backpack"] call FNC_AddItem;
	["ACE_personalAidKit", 3, "backpack"] call FNC_AddItem;
	
	["fow_15Rnd_762x33",8,"vest"] call FNC_AddItem; //Magazines
	
	["fow_w_m1_carbine"] call FNC_AddItem; //Primary Rifle
	
};

case (package + "RTO"): { //USMCRTO
	
	["fow_u_usmc_p41_01_private"] call FNC_AddItem;
	["fow_b_us_radio"] call FNC_AddItem;
	
	ADD_GROUP(uniitems);
	
	["fow_h_us_m1_nco"] call FNC_AddItem; //Helmet
	["fow_v_us_ab_garand"] call FNC_AddItem;
	
	["fow_e_mk2",2,"vest"] call FNC_AddItem; //Frag Grenade
	["SmokeShell",1,"vest"] call FNC_AddItem; //Smoke Grenade
	
	["fow_8Rnd_762x63",1,"uniform"] call FNC_AddItem; //Magazines
	["fow_8Rnd_762x63",12,"vest"] call FNC_AddItem; //Magazines
	["ACRE_PRC148",1,"backpack"] call FNC_AddItem;
	
	["fow_w_m1_garand"] call FNC_AddItem; //Primary Rifle
	
};

case (package + "TANK"): { //USMCTANKER
	
	["Binocular"] call FNC_AddItem;
	
	["fow_u_usmc_p42_01_dyed01_1_private"] call FNC_AddItem;
	["fow_v_usmc_45"] call FNC_AddItem;
	["fow_b_usmc_m1928_02"] call FNC_AddItem;
	ADD_GROUP(uniitems);
	
	["fow_h_us_flight_helmet"] call FNC_AddItem; //Helmet
	["fow_v_us_ab_carbine_nco"] call FNC_AddItem;
	
	["SmokeShell",1,"vest"] call FNC_AddItem; //Smoke Grenade
	["SmokeShellRed",1,"vest"] call FNC_AddItem; //Smoke Grenade
	["SmokeShellGreen",1,"vest"] call FNC_AddItem; //Smoke Grenade
	
	["fow_7Rnd_45acp",4,"uniform"] call FNC_AddItem; //Magazines
	["CUP_30Rnd_45ACP_M3A1_BLK_M",4,"vest"] call FNC_AddItem; //Magazines
	
	["fow_w_m1911"] call FNC_AddItem; //Primary Rifle
	["CUP_smg_M3A1_blk"] call FNC_AddItem; //Primary Rifle
	
};

case (package + "PIL"): { //USPILOT
	
	
	["fow_u_us_pilot_01"] call FNC_AddItem; //Helmet
	["fow_b_parachute"] call FNC_AddItem;
	["sab_fl_pilot_cap"] call FNC_AddItem;
	["sab_wwi_goggles"] call FNC_AddItem;
	["ItemGPS"] call FNC_AddItem;


	
	ADD_GROUP(uniitems);
	
	["fow_7Rnd_45acp",6,"uniform"] call FNC_AddItem; //Magazines
	
	["fow_w_m1911"] call FNC_AddItem; //Primary Rifle
	
};