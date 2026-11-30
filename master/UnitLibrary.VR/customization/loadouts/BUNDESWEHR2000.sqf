//AUTHOR: ParaffinOil
//
//[this, "GER_CO"] call FNC_GearScript;
//[this, "GER_2IC"] call FNC_GearScript;
//[this, "GER_MD"] call FNC_GearScript;
//[this, "GER_MG"] call FNC_GearScript;
//[this, "GER_MGA"] call FNC_GearScript;
//[this, "GER_SL"] call FNC_GearScript;
//[this, "GER_TL"] call FNC_GearScript;
//[this, "GER_LAT"] call FNC_GearScript;
//[this, "GER_ENG"] call FNC_GearScript;
//[this, "GER_RIF"] call FNC_GearScript;
//[this, "GER_CREW"] call FNC_GearScript;
//[this, "GER_ODATL"] call FNC_GearScript;
//[this, "GER_ODABR"] call FNC_GearScript;
//[this, "GER_ODABRA"] call FNC_GearScript;
//[this, "GER_ODAAR"] call FNC_GearScript;
//[this, "GER_ODAMD"] call FNC_GearScript;
//[this, "GER_Pilot"] call FNC_GearScript;


#define package "GER_"


SET_GROUP(uniform75th)
	["CUP_U_B_GER_Fleck_Crye2","CUP_U_B_GER_Fleck_Crye"] call FNC_AddItemRandom; // Uniform
	["CUP_H_Ger_M92_Cover_GG_CB","CUP_H_Ger_M92_Cover","CUP_H_Ger_M92_Cover_GG_CF"] call FNC_AddItemRandom; // Helmets
END_GROUP;
	
SET_GROUP(IFAK)
	["ACE_elasticBandage", 5, "uniform"] call FNC_AddItem;
	["ACE_packingBandage", 5, "uniform"] call FNC_AddItem;
	["ACE_morphine", 2, "uniform"] call FNC_AddItem;
	["ACE_epinephrine", 2, "uniform"] call FNC_AddItem;
	["ACE_tourniquet", 4, "uniform"] call FNC_AddItem;
	["cigs_morley_cigpack", 1, "uniform"] call FNC_AddItem;
	["cigs_lighter", 1, "uniform"] call FNC_AddItem;
END_GROUP;
	
SET_GROUP(items)
	["ACRE_PRC343", 1] call FNC_AddItem;
	["ItemMap"] call FNC_AddItem;
	["ItemCompass"] call FNC_AddItem;
	["ItemWatch"] call FNC_AddItem;
	["ACE_Canteen", 1] call FNC_AddItem;
	["ItemGPS"] call FNC_AddItem;
	//["ACE_earplugs"] call FNC_AddItem;
	//["ACE_MapTools"] call FNC_AddItem;
END_GROUP;

SET_GROUP(grenade)
	["HandGrenade", 2, "uniform"] call FNC_AddItem; //Frag grenade
	["SmokeShell", 2, "uniform"] call FNC_AddItem; //White smoke
END_GROUP;
	
	
case (package + "CO"): {
	

	ADD_GROUP(uniform75th);
	["CUP_V_B_GER_PVest_Fleck_Gren"] call FNC_AddItem;  //Vest
	ADD_GROUP(IFAK);
	ADD_GROUP(items);
	ADD_GROUP(grenade);
	["Binocular"] call FNC_AddItem;
	["ACRE_PRC148", 1] call FNC_AddItem; //Long range radio
	

	["CUP_30Rnd_556x45_G36", 10,"vest"] call FNC_AddItem; //Magazines
	["CUP_30Rnd_TE1_Red_Tracer_556x45_G36", 4,"vest"] call FNC_AddItem; //Magazines
	
	["CUP_1Rnd_HEDP_M203", 10,"vest"] call FNC_AddItem; //Magazines
	["CUP_1Rnd_Smoke_M203", 4,"vest"] call FNC_AddItem; //Magazines
	["CUP_1Rnd_SmokeRed_M203", 2,"vest"] call FNC_AddItem; //Magazines
	
	["CUP_arifle_AG36"] call FNC_AddItem; //Primary rifle
	["CUP_optic_G36DualOptics"] call FNC_AddItem; //Primary rifle
	["CUP_30Rnd_556x45_G36"] call FNC_AddItem; //Primary rifle
	

};


case (package + "2IC"): {
	

	ADD_GROUP(uniform75th);
	["CUP_V_B_GER_PVest_Fleck_Gren"] call FNC_AddItem;  //Vest
	ADD_GROUP(IFAK);
	ADD_GROUP(items);
	ADD_GROUP(grenade);
	["Binocular"] call FNC_AddItem;
	["ACRE_PRC148", 1] call FNC_AddItem; //Long range radio
	

	["CUP_30Rnd_556x45_G36", 10,"vest"] call FNC_AddItem; //Magazines
	["CUP_30Rnd_TE1_Red_Tracer_556x45_G36", 4,"vest"] call FNC_AddItem; //Magazines
	
	["CUP_1Rnd_HEDP_M203", 10,"vest"] call FNC_AddItem; //Magazines
	["CUP_1Rnd_Smoke_M203", 4,"vest"] call FNC_AddItem; //Magazines
	["CUP_1Rnd_SmokeRed_M203", 2,"vest"] call FNC_AddItem; //Magazines
	
	["CUP_arifle_AG36"] call FNC_AddItem; //Primary rifle
	["CUP_optic_G36DualOptics"] call FNC_AddItem; //Primary rifle
	["CUP_30Rnd_556x45_G36"] call FNC_AddItem; //Primary rifle

	

};


case (package + "MD"): {
	

	_unit call FNC_defineMedic;
	ADD_GROUP(uniform75th);
	["CUP_V_B_GER_PVest_Fleck_Med_LT"] call FNC_AddItem;  //Vest
	["CUP_B_GER_Medic_Flecktarn"] call FNC_AddItem;
	ADD_GROUP(IFAK);
	ADD_GROUP(items);
	ADD_GROUP(grenade);
	
	["SmokeShellGreen", 4] call FNC_AddItem; //Green smoke
	
	["CUP_30Rnd_556x45_G36", 6,"vest"] call FNC_AddItem; //Magazines
	["CUP_30Rnd_TE1_Red_Tracer_556x45_G36", 2,"vest"] call FNC_AddItem; //Magazines
	
	
	["CUP_arifle_G36A"] call FNC_AddItem; //Primary rifle	
	["CUP_optic_G36DualOptics"] call FNC_AddItem; //Primary rifle	
	["CUP_30Rnd_556x45_G36"] call FNC_AddItem; //Primary rifle	
	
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


case (package + "MG"): {
	

	ADD_GROUP(uniform75th);
	["CUP_V_B_GER_PVest_Fleck_MG"] call FNC_AddItem;  //Vest
	["CFP_Kitbag_Flecktarn"] call FNC_AddItem;
	ADD_GROUP(IFAK);
	ADD_GROUP(items);
	ADD_GROUP(grenade);
	

	["CUP_120Rnd_TE4_LRT4_Red_Tracer_762x51_Belt_M", 6,"backpack"] call FNC_AddItem; //Magazines
	
	["CUP_lmg_MG3_rail"] call FNC_AddItem; //Primary rifle
	["CUP_optic_ElcanM145"] call FNC_AddItem; //Primary rifle
	["CUP_120Rnd_TE4_LRT4_Red_Tracer_762x51_Belt_M"] call FNC_AddItem; //Primary rifle
	

};

case (package + "MGA"): {
	

	ADD_GROUP(uniform75th);
	["CUP_V_B_GER_PVest_Fleck_RFL"] call FNC_AddItem;  //Vest
	["CFP_Kitbag_Flecktarn"] call FNC_AddItem;
	ADD_GROUP(IFAK);
	ADD_GROUP(items);
	ADD_GROUP(grenade);
	["ACE_EntrenchingTool", 1] call FNC_AddItem; //Entrenching tool
	["Binocular"] call FNC_AddItem;
	
	["CUP_30Rnd_556x45_G36", 6,"vest"] call FNC_AddItem; //Magazines
	["CUP_30Rnd_TE1_Red_Tracer_556x45_G36", 3,"vest"] call FNC_AddItem; //Magazines
	
	
	["CUP_arifle_G36K"] call FNC_AddItem; //Primary rifle
	["CUP_optic_G36DualOptics"] call FNC_AddItem; //Primary rifle


	["CUP_120Rnd_TE4_LRT4_Red_Tracer_762x51_Belt_M", 4,"backpack"] call FNC_AddItem; //Magazines
	["ACE_SpareBarrel", 1,"backpack"] call FNC_AddItem;  // Spare Barrel
	

};

case (package + "SL"): {
	

	ADD_GROUP(uniform75th);
	["CUP_V_B_GER_PVest_Fleck_Gren"] call FNC_AddItem;  //Vest
	ADD_GROUP(IFAK);
	ADD_GROUP(items);
	ADD_GROUP(grenade);
	["Binocular"] call FNC_AddItem;
	["ACRE_PRC148", 1] call FNC_AddItem; //Long range radio
	

	["CUP_30Rnd_556x45_G36", 10,"vest"] call FNC_AddItem; //Magazines
	["CUP_30Rnd_TE1_Red_Tracer_556x45_G36", 4,"vest"] call FNC_AddItem; //Magazines
	
	["CUP_1Rnd_HEDP_M203", 10,"vest"] call FNC_AddItem; //Magazines
	["CUP_1Rnd_Smoke_M203", 4,"vest"] call FNC_AddItem; //Magazines
	["CUP_1Rnd_SmokeRed_M203", 2,"vest"] call FNC_AddItem; //Magazines
	
	["CUP_arifle_AG36"] call FNC_AddItem; //Primary rifle
	["CUP_optic_G36DualOptics"] call FNC_AddItem; //Primary rifle
	["CUP_30Rnd_556x45_G36"] call FNC_AddItem; //Primary rifle

};

case (package + "TL"): {
	

	ADD_GROUP(uniform75th);
	["CUP_V_B_GER_PVest_Fleck_Gren"] call FNC_AddItem;  //Vest
	ADD_GROUP(IFAK);
	ADD_GROUP(items);
	ADD_GROUP(grenade);
	["Binocular"] call FNC_AddItem;
	
	["CUP_30Rnd_556x45_G36", 10,"vest"] call FNC_AddItem; //Magazines
	["CUP_30Rnd_TE1_Red_Tracer_556x45_G36", 4,"vest"] call FNC_AddItem; //Magazines
	
	["CUP_1Rnd_HEDP_M203", 10,"vest"] call FNC_AddItem; //Magazines
	["CUP_1Rnd_Smoke_M203", 4,"vest"] call FNC_AddItem; //Magazines
	["CUP_1Rnd_SmokeRed_M203", 2,"vest"] call FNC_AddItem; //Magazines
	
	["CUP_arifle_AG36"] call FNC_AddItem; //Primary rifle
	["CUP_optic_G36DualOptics"] call FNC_AddItem; //Primary rifle
	["CUP_30Rnd_556x45_G36"] call FNC_AddItem; //Primary rifle

};

case (package + "LAT"): {
	

	ADD_GROUP(uniform75th);
	["CUP_V_B_GER_PVest_Fleck_RFL"] call FNC_AddItem;  //Vest
	["CFP_Kitbag_Flecktarn"] call FNC_AddItem;
	ADD_GROUP(IFAK);
	ADD_GROUP(items);
	ADD_GROUP(grenade);
	["ACE_EntrenchingTool", 1] call FNC_AddItem; //Entrenching tool
	

	["CUP_30Rnd_556x45_G36", 10,"vest"] call FNC_AddItem; //Magazines
	["CUP_30Rnd_TE1_Red_Tracer_556x45_G36", 4,"vest"] call FNC_AddItem; //Magazines
	
	["CUP_arifle_G36K"] call FNC_AddItem; //Primary rifle
	["CUP_optic_G36DualOptics"] call FNC_AddItem; //Primary rifle
	
	["CUP_launch_PzF3"] call FNC_AddItem; //Primary rifle
	

};



case (package + "ENG"): {
	

	ADD_GROUP(uniform75th);
	["CUP_V_B_GER_Carrier_Vest"] call FNC_AddItem;  //Vest
	["CFP_Kitbag_Flecktarn"] call FNC_AddItem;
	ADD_GROUP(IFAK);
	ADD_GROUP(items);
	ADD_GROUP(grenade);
	
	["ATMine_Range_Mag", 3,"backpack"] call FNC_AddItem; //Magazines
	

	["CUP_30Rnd_556x45_G36", 8,"vest"] call FNC_AddItem; //Magazines

	["CUP_30Rnd_Sa58_M_TracerR", 4,"vest"] call FNC_AddItem; //Magazines
	
	["CUP_arifle_G36K"] call FNC_AddItem; //Primary rifle
	["CUP_optic_G36DualOptics"] call FNC_AddItem; //Primary rifle

};


case (package + "RIF"): {
	


	ADD_GROUP(uniform75th);
	["cwr3_o_vest_harness_ak74"] call FNC_AddItem;  //Vest
	["cwr3_o_backpack_harness_roll"] call FNC_AddItem;
	ADD_GROUP(IFAK);
	ADD_GROUP(items);
	ADD_GROUP(grenade);
	["ACE_EntrenchingTool", 1] call FNC_AddItem; //Entrenching tool
	

	["CUP_30Rnd_556x45_G36", 10,"vest"] call FNC_AddItem; //Magazines

	["CUP_30Rnd_Sa58_M_TracerR", 4,"vest"] call FNC_AddItem; //Magazines
	
	["CUP_arifle_G36K"] call FNC_AddItem; //Primary rifle
	["CUP_optic_G36DualOptics"] call FNC_AddItem; //optic
	["CUP_30Rnd_556x45_G36"] call FNC_AddItem; //starter mag
	
	
	

};

case (package + "CREW"): {
	

	["grcb_U_BDUv2_czvz60"] call FNC_AddItem;  //Vest
	["cwr3_o_headgear_tsh4_tan"] call FNC_AddItem;  //Vest
	["cwr3_o_vest_beltkit_ak74"] call FNC_AddItem;  //Vest
	["cwr3_o_backpack_harness_roll"] call FNC_AddItem;
	ADD_GROUP(IFAK);
	ADD_GROUP(items);
	ADD_GROUP(grenade);
	["Binocular"] call FNC_AddItem;
	["ACRE_PRC148", 1] call FNC_AddItem; //Long range radio
	
	["ToolKit"] call FNC_AddItem; //Primary rifle

	["CUP_20Rnd_B_765x17_Ball_M", 4,"vest"] call FNC_AddItem; //Magazines
	["CUP_smg_SA61"] call FNC_AddItem; //Primary rifle


};

case (package + "ODATL"): {
	


	["CUP_I_B_PMC_Unit_39"] call FNC_AddItem;
	["CUP_H_OpsCore_Covered_MCAM_US"] call FNC_AddItem;
	["CUP_V_JPC_weaponsbelt_mc"] call FNC_AddItem;
	ADD_GROUP(IFAK);
	ADD_GROUP(items);
	ADD_GROUP(grenade);
	["Binocular"] call FNC_AddItem;
	["ACRE_PRC148", 1] call FNC_AddItem; //Long range radio
	["ACE_CableTie", 2, "vest"] call FNC_AddItem; //Magazines


	["CUP_30Rnd_556x45_Emag_Tracer_Yellow", 8,"vest"] call FNC_AddItem; //Magazines
	["CUP_arifle_HK416_CQB_Desert"] call FNC_AddItem; //Primary rifle
	["CUP_muzzle_snds_M16_coyote"] call FNC_AddItem; // Weapon Sight
	["CUP_acc_ANPEQ_2_desert"] call FNC_AddItem; // Weapon Sight
	["CUP_optic_G33_HWS_COYOTE"] call FNC_AddItem; // Weapon Sight
	
	["CUP_17Rnd_9x19_glock17", 4,"vest"] call FNC_AddItem; //Magazines
	["CUP_hgun_Glock17_blk"] call FNC_AddItem; //Sidearm
	

};

case (package + "ODABR"): {
	


	["CUP_I_B_PMC_Unit_42"] call FNC_AddItem;
	["CUP_H_OpsCore_Covered_AOR1_US_SF"] call FNC_AddItem;
	["CFP_CarrierRig_Breacher_Multicam"] call FNC_AddItem;
	ADD_GROUP(IFAK);
	ADD_GROUP(items);
	ADD_GROUP(grenade);
	["CFP_AssaultPack_Multicam"] call FNC_AddItem;	
	["ACE_CableTie", 2, "vest"] call FNC_AddItem; //Magazines


	["CUP_30Rnd_556x45_Emag", 8,"vest"] call FNC_AddItem; //Magazines
	["CUP_arifle_HK416_CQB_Black"] call FNC_AddItem; //Primary rifle
	["CUP_muzzle_snds_M16"] call FNC_AddItem; // Weapon Sight
	["CUP_acc_ANPEQ_15_Black"] call FNC_AddItem; // Weapon Sight
	["CUP_optic_G33_HWS_BLK"] call FNC_AddItem; // Weapon Sight
	
	["CUP_17Rnd_9x19_glock17", 2,"vest"] call FNC_AddItem; //Magazines
	["CUP_hgun_Glock17_blk"] call FNC_AddItem; //Sidearm
	
	["CUP_sgun_M1014_Entry_vfg", 1,"backpack"] call FNC_AddItem; //Extra Gun
	["CUP_6Rnd_12Gauge_Pellets_No00_Buck", 6,"backpack"] call FNC_AddItem;

};

case (package + "ODABRA"): {
	


	["CUP_I_B_PMC_Unit_38"] call FNC_AddItem;
	["CUP_H_OpsCore_Covered_MCAM_US"] call FNC_AddItem;
	["CFP_LBT6094_operator_Multicam"] call FNC_AddItem;
	ADD_GROUP(IFAK);
	ADD_GROUP(items);
	ADD_GROUP(grenade);
	["CFP_Cutters"] call FNC_AddItem;	
	["ACE_CableTie", 2, "vest"] call FNC_AddItem; //Magazines


	["ACE_Clacker", 1,"vest"] call FNC_AddItem; //Magazines
	["DemoCharge_Remote_Mag", 1,"vest"] call FNC_AddItem; //Magazines
	["CUP_30Rnd_556x45_Emag", 15,"vest"] call FNC_AddItem; //Magazines
	["CUP_arifle_HK416_CQB_Black"] call FNC_AddItem; //Primary rifle
	["CUP_muzzle_snds_M16"] call FNC_AddItem; // Weapon Sight
	["CUP_acc_ANPEQ_15_Black"] call FNC_AddItem; // Weapon Sight
	["CUP_optic_G33_HWS_BLK"] call FNC_AddItem; // Weapon Sight
	
	["CUP_17Rnd_9x19_glock17", 3,"vest"] call FNC_AddItem; //Magazines
	["CUP_hgun_Glock17_blk"] call FNC_AddItem; //Sidearm
	

};

case (package + "ODAAR"): {
	


	["CUP_I_B_PMC_Unit_43"] call FNC_AddItem;
	["CUP_H_OpsCore_Covered_AOR1_US_SF"] call FNC_AddItem;
	["CFP_CarrierRig_Gunner_Multicam"] call FNC_AddItem;
	ADD_GROUP(IFAK);
	ADD_GROUP(items);
	ADD_GROUP(grenade);
	["CFP_AssaultPack_Multicam"] call FNC_AddItem;	
	["ACE_CableTie", 2, "vest"] call FNC_AddItem; //Magazines

	["CUP_100Rnd_TE4_LRT4_Red_Tracer_762x51_Belt_M", 4,"vest"] call FNC_AddItem; //Magazines
	["CUP_lmg_Mk48_des"] call FNC_AddItem; //Primary rifle
	["muzzle_snds_H_MG"] call FNC_AddItem; // Weapon Sight
	["CUP_acc_ANPEQ_15"] call FNC_AddItem; // Weapon Sight
	["CUP_optic_Elcan_SpecterDR_KF_RMR_black"] call FNC_AddItem; // Weapon Sight
	
	["CUP_17Rnd_9x19_glock17", 4,"vest"] call FNC_AddItem; //Magazines
	["CUP_hgun_Glock17_blk"] call FNC_AddItem; //Sidearm
	
	["CUP_100Rnd_TE4_LRT4_Red_Tracer_762x51_Belt_M", 5,"backpack"] call FNC_AddItem; //Magazines
	["ACE_SpareBarrel", 1,"backpack"] call FNC_AddItem;  // Spare Barrel

};

case (package + "ODAMD"): {
	

	_unit call FNC_defineMedic;
	["CUP_I_B_PMC_Unit_40"] call FNC_AddItem;
	["CUP_H_OpsCore_Covered_MCAM_US"] call FNC_AddItem;
	["CUP_V_JPC_weaponsbelt_mc"] call FNC_AddItem;
	ADD_GROUP(IFAK);
	ADD_GROUP(items);
	ADD_GROUP(grenade);
	["CFP_AssaultPack_Multicam"] call FNC_AddItem;	
	["ACE_CableTie", 2, "vest"] call FNC_AddItem; //Magazines


	["CUP_30Rnd_556x45_Emag_Tracer_Yellow", 8,"vest"] call FNC_AddItem; //Magazines
	["CUP_arifle_HK416_CQB_Desert"] call FNC_AddItem; //Primary rifle
	["CUP_muzzle_snds_M16_coyote"] call FNC_AddItem; // Weapon Sight
	["CUP_acc_ANPEQ_2_desert"] call FNC_AddItem; // Weapon Sight
	["CUP_optic_G33_HWS_COYOTE"] call FNC_AddItem; // Weapon Sight
	
	["CUP_17Rnd_9x19_glock17", 4,"vest"] call FNC_AddItem; //Magazines
	["CUP_hgun_Glock17_blk"] call FNC_AddItem; //Sidearm
	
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



case (package + "Pilot"): {
	


	["cwr3_b_uniform_pilot"] call FNC_AddItem;
	["CUP_V_B_USArmy_PilotVest"] call FNC_AddItem;
	["CFP_SOARCREW_STACHE"] call FNC_AddItem;
	ADD_GROUP(IFAK);
	ADD_GROUP(items);
	ADD_GROUP(grenade);
	["ACRE_PRC148", 1] call FNC_AddItem; //Long range radio
	


	["CUP_30Rnd_556x45_Stanag", 5,"vest"] call FNC_AddItem; //Magazines
	["CUP_arifle_M4A1_standard_short_wdl"] call FNC_AddItem; //Primary rifle
	
	["CUP_17Rnd_9x19_glock17", 2,"vest"] call FNC_AddItem; //Magazines
	["CUP_hgun_Glock17_blk"] call FNC_AddItem; //Sidearm
	

};

