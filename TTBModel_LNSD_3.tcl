wipe ; #==============================================
#      Created by Jinghao Pan from XMU
# #====================================================    
if { [file exists TTB_LNSD_3] == 0 } {
	file mkdir TTB_LNSD_3;
} 
model basic -ndm 3 -ndf 6;

source TTBModel_rail_new.tcl;# 需要改
#source ex7span_wheelset.tcl;# 需要改
source TTBModel_train_LNSD_3.tcl;



set dT 0.001;
set pVel 102;#m/s
set nL 20;#精力荷载步
set omiga [expr $pVel/$R0*1.0];#53.14434782608696
set pInitLocation 0.0;# the initial location of the rearest wheel
set Loc1 [expr 0+$pInitLocation] ;# 0
set Loc2 [expr $la+$pInitLocation];#2.1
set Loc3 [expr $lb+$pInitLocation];#11.1
set Loc4 [expr $la+$lb+$pInitLocation];#13.2
puts "N_span=[expr $N_span], Vel=[expr $pVel] "
# =============================
set WheelP "0 0 0    0 0 0.25 $omiga $pVel $Ew $miuWheel $R0";
set RailL  "0 0 $zr -0.05 0 0 $Er $miuRail $Iry $Irz $Jr $Ar";
set RailR  "0 0 $zr  0.05 0 0 $Er $miuRail $Iry $Irz $Jr $Ar";
set DelList "0 0 0";#
set DelLocList "14.5 15 15.5";#

set NodeListL1 "[concat 1 $NodeIDLeft_12]";
set NodeListL2 "[concat 2 $NodeIDLeft_12]";
set NodeListL3 "[concat 3 $NodeIDLeft_12]";
set NodeListL4 "[concat 4 $NodeIDLeft_12]";
set NodeListR1 "[concat 1001 $NodeIDRight_12]";
set NodeListR2 "[concat 1002 $NodeIDRight_12]";
set NodeListR3 "[concat 1003 $NodeIDRight_12]";
set NodeListR4 "[concat 1004 $NodeIDRight_12]";

#Right wheel-rail elements                                                                              irregRht.txt
element WheelRail 200001 $dT $Loc1 $nL -WPara $WheelP -RPara $RailR -NodeList $NodeListR1 UIC50Fine.txt myIrregRht.txt ML95_R_New.txt R;
element WheelRail 200002 $dT $Loc2 $nL -WPara $WheelP -RPara $RailR -NodeList $NodeListR2 UIC50Fine.txt myIrregRht.txt ML95_R_New.txt R;
element WheelRail 200003 $dT $Loc3 $nL -WPara $WheelP -RPara $RailR -NodeList $NodeListR3 UIC50Fine.txt myIrregRht.txt ML95_R_New.txt R;
element WheelRail 200004 $dT $Loc4 $nL -WPara $WheelP -RPara $RailR -NodeList $NodeListR4 UIC50Fine.txt myIrregRht.txt ML95_R_New.txt R;
#Left wheel-rail elements                                                                               
element WheelRail 100001 $dT $Loc1 $nL -WPara $WheelP -RPara $RailL -NodeList $NodeListL1 UIC50Fine.txt myIrregLft.txt ML95_L_New.txt L;
element WheelRail 100002 $dT $Loc2 $nL -WPara $WheelP -RPara $RailL -NodeList $NodeListL2 UIC50Fine.txt myIrregLft.txt ML95_L_New.txt L;
element WheelRail 100003 $dT $Loc3 $nL -WPara $WheelP -RPara $RailL -NodeList $NodeListL3 UIC50Fine.txt myIrregLft.txt ML95_L_New.txt L;
element WheelRail 100004 $dT $Loc4 $nL -WPara $WheelP -RPara $RailL -NodeList $NodeListL4 UIC50Fine.txt myIrregLft.txt ML95_L_New.txt L;



set error 10;
set maxIt 20;
constraints Transformation; 
numberer Plain;
system UmfPack;
test NormUnbalance $error $maxIt 1;
algorithm Newton;
integrator LoadControl  0.001;
analysis Static;

set startT [clock seconds];
analyze $nL;#
puts "!!!!!!!!!!!!!!!!!!!!!!!! static analysis finished !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!"


 # ----------------------------------------------------------------------------
 wipeAnalysis;

 constraints Transformation;
 numberer Plain;
 system UmfPack;#UmfPack  BandGeneral
 test NormUnbalance $error $maxIt 5  ;#NormUnbalance NormDispIncr

 #algorithm Newton;
 algorithm LinearSubstructure -factorOnce
 integrator Newmark 0.5 0.25;
 analysis Transient;
 analyze [expr int( (32.6*($N_span+2)-$Loc4)/$pVel/$dT)+1 ]  $dT;
 #analyze 1000  $dT;

 # analyze [expr int( ($Lele*($Nnode-1)-$Loc1)/$pVel/$dT) -1 ]  $dT;
 set endT [clock seconds]
 puts "Execution time: [expr $endT-$startT] seconds."
wipe;

 #analyze [expr int(($Lele*$Nnode-$Loc4)/$pVel/$dT-2)] $dT;