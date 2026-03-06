#  |Constructor:Yongdou Liu from XMU    |
#  | 单位: m、kg、sec、N、Pa            |
#  | 坐标：X沿线路走向为正，Z向上为正 。|
#===========================================
global R0 la lb Ew miuWheel;

set R0 0.43; 
set zFrame 0.46;
set zCar 1.849;
set la 2.1;
set lb 11.1;

set Ew 2.06e11; 
set miuWheel 0.296;

# # 质量和惯性矩
# set Mw 933; 	set Iwx 461.4; 	set Iwy 61.6;  	set Iwz 461.4;
# set Ma 176;		set Iax 144.5;	set Iay 2.2; 	set Iaz 144.5;
# set Mt 1982; 	set Itx 1398.5; set Ity 2667; 	set Itz 2667;
# set Mc 11160; 	set Icx 14952.9; 	set Icy 225365.4; 	set Icz 224994.9;

# masses and inertia 质量和惯性矩
set Mw 2400; 	set Iwx 1200; 		set Iwy 140;   		set Iwz 1200;
set Ma 1760;		set Iax 1440.5;	set Iay 20.2; 	set Iaz 1440.5;
set Mt 2400; 	set Itx 2400.0; 	set Ity 6800; 		set Itz 7200.0;
set Mc 44000; 	set Icx 1.0e5; 		set Icy 2.7e6; 		set Icz 2.7e6;



# 轮对的等效质量，但是把轮对的分配到了两个轮子上面
set Mwheel  407.629373;
set Mcenter 117.741254;

# =========================轮对模型==========================================================================
#加宽轮对的宽度，对rolling line distance 不了解
set y0 0.7523;#7523
set y1 0.90;
node 1    0              	 -$y0  $R0;
node 2    [expr $la]   		 -$y0  $R0;
node 3    [expr $lb]   		 -$y0  $R0;
node 4    [expr $lb+$la] 	 -$y0  $R0;

node 1001 0              	  $y0  $R0;
node 1002 [expr $la]     	  $y0  $R0;
node 1003 [expr $lb]     	  $y0  $R0;
node 1004 [expr $lb+$la] 	  $y0  $R0;

node 51   0              	 -$y1  $R0;
node 52   [expr $la]   		 -$y1  $R0;
node 53   [expr $lb]   		 -$y1  $R0;
node 54   [expr $lb+$la] 	 -$y1  $R0;

node 1051 0              	  $y1  $R0;
node 1052 [expr $la]     	  $y1  $R0;
node 1053 [expr $lb]     	  $y1  $R0;
node 1054 [expr $lb+$la] 	  $y1  $R0;

#node 2001 0              	 0    $R0  -mass $Mw $Mw $Mw  $Iwx $Iwy $Iwz;
node 2001 0              	 0    $R0  -mass [expr $Mw+$Ma]  [expr $Mw+$Ma]  [expr $Mw+$Ma]    [expr $Iwx+$Iax]  [expr $Iwy+$Iay]  [expr $Iwz+$Iaz];
node 2002 [expr $la]     	 0    $R0  -mass [expr $Mw+$Ma]  [expr $Mw+$Ma]  [expr $Mw+$Ma]    [expr $Iwx+$Iax]  [expr $Iwy+$Iay]  [expr $Iwz+$Iaz];
node 2003 [expr $lb]     	 0    $R0  -mass [expr $Mw+$Ma]  [expr $Mw+$Ma]  [expr $Mw+$Ma]    [expr $Iwx+$Iax]  [expr $Iwy+$Iay]  [expr $Iwz+$Iaz];
node 2004 [expr $lb+$la] 	 0    $R0  -mass [expr $Mw+$Ma]  [expr $Mw+$Ma]  [expr $Mw+$Ma]    [expr $Iwx+$Iax]  [expr $Iwy+$Iay]  [expr $Iwz+$Iaz];

 for {set i 1} {$i<=4} {incr i 1} {
	fix [expr $i+2000] 	0 0 0  0 1 0;
 }

#fix 2001 	0 0 0  0 1 0;

# ------------rigid section parameters
set ARigid 1.0e3; 	set GRigid 7.9E10; 	set ERigid 2.0e11;
set IxRigid 0.1; 	set IyRigid 0.1; 	set IzRigid 0.1;

set transf1 1;
geomTransf Linear $transf1 0 0 1;#vec_xz X x = y

#左半个轮轴
element elasticBeamColumn 2001    1    	2001 $ARigid $ERigid $GRigid $IxRigid $IyRigid $IzRigid $transf1;
element elasticBeamColumn 2002    2    	2002 $ARigid $ERigid $GRigid $IxRigid $IyRigid $IzRigid $transf1;
element elasticBeamColumn 2003    3    	2003 $ARigid $ERigid $GRigid $IxRigid $IyRigid $IzRigid $transf1;
element elasticBeamColumn 2004    4    	2004 $ARigid $ERigid $GRigid $IxRigid $IyRigid $IzRigid $transf1;
#右半个轮轴
element elasticBeamColumn 2101    2001 	1001 $ARigid $ERigid $GRigid $IxRigid $IyRigid $IzRigid $transf1;
element elasticBeamColumn 2102    2002 	1002 $ARigid $ERigid $GRigid $IxRigid $IyRigid $IzRigid $transf1;
element elasticBeamColumn 2103    2003 	1003 $ARigid $ERigid $GRigid $IxRigid $IyRigid $IzRigid $transf1;
element elasticBeamColumn 2104    2004 	1004 $ARigid $ERigid $GRigid $IxRigid $IyRigid $IzRigid $transf1;

# # 左侧外伸的臂
element elasticBeamColumn 2051    1    	51   $ARigid $ERigid $GRigid $IxRigid $IyRigid $IzRigid $transf1;
element elasticBeamColumn 2052    2    	52   $ARigid $ERigid $GRigid $IxRigid $IyRigid $IzRigid $transf1;
element elasticBeamColumn 2053    3    	53   $ARigid $ERigid $GRigid $IxRigid $IyRigid $IzRigid $transf1;
element elasticBeamColumn 2054    4    	54   $ARigid $ERigid $GRigid $IxRigid $IyRigid $IzRigid $transf1;
# # 右侧外伸的臂
element elasticBeamColumn 2151    1001 	1051 $ARigid $ERigid $GRigid $IxRigid $IyRigid $IzRigid $transf1;
element elasticBeamColumn 2152    1002 	1052 $ARigid $ERigid $GRigid $IxRigid $IyRigid $IzRigid $transf1;
element elasticBeamColumn 2153    1003 	1053 $ARigid $ERigid $GRigid $IxRigid $IyRigid $IzRigid $transf1;
element elasticBeamColumn 2154    1004 	1054 $ARigid $ERigid $GRigid $IxRigid $IyRigid $IzRigid $transf1;

# =======================转向架=============================================================================
set y2 0.935;
set y3 1.130;

node  501 [expr $la/2]   	  0     $zFrame -mass  $Mt  $Mt  $Mt  $Itx  $Ity  $Itz;# 转向架中间节点
node  101 [expr 0]       	  -$y1  $zFrame;
node  103 [expr $la]     	  -$y1  $zFrame;
node 1101 [expr 0]       	   $y1  $zFrame;
node 1103 [expr $la]     	   $y1  $zFrame;

node 152  [expr $la/2]     	  -$y2  $zFrame;
node 1152 [expr $la/2]     	   $y2  $zFrame;

node  154  [expr $la/2     + 0.48] 	 -$y3 $zFrame;
node 1154  [expr $la/2     - 0.48] 	  $y3 $zFrame;

node  502 [expr $lb+$la/2] 	  0     $zFrame -mass  $Mt  $Mt  $Mt  $Itx  $Ity  $Itz;# 转向架中间节点
node  104 [expr $lb]     	  -$y1  $zFrame;
node  106 [expr $lb+$la] 	  -$y1  $zFrame;
node 1104 [expr $lb]     	   $y1  $zFrame;
node 1106 [expr $lb+$la] 	   $y1  $zFrame;

node  155 [expr $la/2+$lb] 	  -$y2  $zFrame;
node 1155 [expr $la/2+$lb] 	   $y2  $zFrame;

node  156  [expr $lb+$la/2 + 0.48] 	 -$y3 $zFrame;
node 1156  [expr $lb+$la/2 - 0.48] 	  $y3 $zFrame;


rigidLink beam  501  101;
rigidLink beam  501  103;
rigidLink beam  501 1101;
rigidLink beam  501 1103;
rigidLink beam  501  152;
rigidLink beam  501 1152;
rigidLink beam  501  154;
rigidLink beam  501 1154;

rigidLink beam  502  104;
rigidLink beam  502  106;
rigidLink beam  502 1104;
rigidLink beam  502 1106;
rigidLink beam  502  155;
rigidLink beam  502 1155;
rigidLink beam  502  156;
rigidLink beam  502 1156;

# =====================车体 =============================================================================
node 401  [expr $la/2]      	-$y2 	$zCar;
node 402  [expr $la/2+$lb]  	-$y2 	$zCar;
node 1401 [expr $la/2]      	 $y2 	$zCar;
node 1402 [expr $la/2+$lb]   	 $y2 	$zCar;
node 601  [expr $la/2]      	 0   	$zCar;
node 602  [expr $la/2+$lb]  	 0   	$zCar;
node 603  [expr $la/2+$lb/2] 	 0   	$zCar -mass $Mc  $Mc  $Mc  $Icx  $Icy  $Icz;

node 451  [expr $la/2+0.48]      	-$y3 	$zCar;
node 452  [expr $la/2+$lb+0.48]  	-$y3 	$zCar;
node 1451 [expr $la/2-0.48]      	 $y3 	$zCar;
node 1452 [expr $la/2+$lb-0.48]  	 $y3 	$zCar;

# # 车体
rigidLink beam   603  601;
rigidLink beam   603  602;
rigidLink beam   603  401;
rigidLink beam   603 1401;
rigidLink beam   603  451;
rigidLink beam   603 1451;
rigidLink beam   603  402;
rigidLink beam   603 1402;
rigidLink beam   603  452;
rigidLink beam   603 1452;

# # =========================一系弹簧阻尼 轮对-转向架的连接=============================
set K1x [expr 6.21e6*2.0];  	set C1x [expr 86.29e3*2.0];
set K1y 2.06e6           ;  	set C1y 70.29e3;
set K1z 1.28e6           ;  	set C1z 55.41e3;

# 材料参数 K=EA/L====> E=K*L/A;
uniaxialMaterial Elastic 1  $K1x;
uniaxialMaterial Elastic 2  $K1y;
uniaxialMaterial Elastic 3  $K1z;
uniaxialMaterial Viscous 11 $C1x  1.0;
uniaxialMaterial Viscous 12 $C1y  1.0;
uniaxialMaterial Viscous 13 $C1z  1.0;

# # 一系弹簧
element twoNodeLink    1    51  101 -mat  3 1 2 -dir 1 2 3  -orient 0 0 1   1 0 0;
element twoNodeLink    2    52  103 -mat  3 1 2 -dir 1 2 3  -orient 0 0 1   1 0 0;
element twoNodeLink    3    53  104 -mat  3 1 2 -dir 1 2 3  -orient 0 0 1   1 0 0;
element twoNodeLink    4    54  106 -mat  3 1 2 -dir 1 2 3  -orient 0 0 1   1 0 0;#左
element twoNodeLink 1001  1051 1101 -mat  3 1 2 -dir 1 2 3  -orient 0 0 1   1 0 0;
element twoNodeLink 1002  1052 1103 -mat  3 1 2 -dir 1 2 3  -orient 0 0 1   1 0 0;
element twoNodeLink 1003  1053 1104 -mat  3 1 2 -dir 1 2 3  -orient 0 0 1   1 0 0;
element twoNodeLink 1004  1054 1106 -mat  3 1 2 -dir 1 2 3  -orient 0 0 1   1 0 0;#右

# # 一系阻尼
element twoNodeLink   51    51  101 -mat 13 11 12 -dir 1 2 3 -orient 0 0 1   1 0 0;
element twoNodeLink   52    52  103 -mat 13 11 12 -dir 1 2 3 -orient 0 0 1   1 0 0;
element twoNodeLink   53    53  104 -mat 13 11 12 -dir 1 2 3 -orient 0 0 1   1 0 0;
element twoNodeLink   54    54  106 -mat 13 11 12 -dir 1 2 3 -orient 0 0 1   1 0 0;#左
element twoNodeLink 1051  1051 1101 -mat 13 11 12 -dir 1 2 3 -orient 0 0 1   1 0 0;
element twoNodeLink 1052  1052 1103 -mat 13 11 12 -dir 1 2 3 -orient 0 0 1   1 0 0;
element twoNodeLink 1053  1053 1104 -mat 13 11 12 -dir 1 2 3 -orient 0 0 1   1 0 0;
element twoNodeLink 1054  1054 1106 -mat 13 11 12 -dir 1 2 3 -orient 0 0 1   1 0 0;#右


# # =========================二系弹簧阻尼 车体-转向架的连接=============================
set K2x 75.0e3 ; 	set C2x 26.04e3;
set K2y 75.0e3 ; 	set C2y 26.04e3;
set K2z 2.5e5  ; 	set C2z 47.54e3;
set D2z 21.0e3 ;

uniaxialMaterial Elastic 301  $K2x;
uniaxialMaterial Elastic 302  $K2y;
uniaxialMaterial Elastic 303  $K2z;
uniaxialMaterial Viscous 311  $C2x  1.0;
uniaxialMaterial Viscous 312  $C2y  1.0;
uniaxialMaterial Viscous 313  $C2z  1.0;
uniaxialMaterial Viscous 314  $D2z  1.0;

# # 二系弹簧
element twoNodeLink  301     152  401 -mat 303  301 302 -dir  1   2 3  -orient 0 0 1  1 0 0;
element twoNodeLink  302     155  402 -mat 303  301 302 -dir  1   2 3  -orient 0 0 1  1 0 0;#左
element twoNodeLink 1301    1152 1401 -mat 303  301 302 -dir  1   2 3  -orient 0 0 1  1 0 0;
element twoNodeLink 1302    1155 1402 -mat 303  301 302 -dir  1   2 3  -orient 0 0 1  1 0 0;#右

# 二系阻尼
element twoNodeLink  401     152  451 -mat 313  311 312 -dir  1   2 3  -orient 0 0 1  1 0 0;
element twoNodeLink  402     155  452 -mat 313  311 312 -dir  1   2 3  -orient 0 0 1  1 0 0;#左
element twoNodeLink 1401    1152 1451 -mat 313  311 312 -dir  1   2 3  -orient 0 0 1  1 0 0;
element twoNodeLink 1402    1155 1452 -mat 313  311 312 -dir  1   2 3  -orient 0 0 1  1 0 0;#右

element twoNodeLink  403     451  154 -mat 314 -dir 1  -orient 0 0 1 1 0 0;
element twoNodeLink  404     452  156 -mat 314 -dir 1  -orient 0 0 1 1 0 0;#左
element twoNodeLink 1403    1451 1154 -mat 314 -dir 1  -orient 0 0 1 1 0 0;
element twoNodeLink 1404    1452 1156 -mat 314 -dir 1  -orient 0 0 1 1 0 0;#右

pattern Plain 2 { Series -time  { 0.0   0.01   10000.0 }
                        -values { 0.0   1.0   1.0 } }  {
	set g 9.801;
	#load 2001  0 0 [expr -$Mw*$g]   0 0 0;
	# 轮子自重
	for {set i 1} {$i<=4} {incr i 1} {
		 load [expr $i+2000]  0 0 [expr -($Mw+$Ma)*$g]   0 0 0;
	 }
	
	 # 转向架自重
	 load 501   0 0 [expr -$Mt*$g]   0 0 0;
	 load 502   0 0 [expr -$Mt*$g]   0 0 0;
	 # 车体自重
	 load 603   0 0 [expr -$Mc*$g] 0 0 0;
	 #桥自重
	 
}

# pattern Plain 3 { Series          -time  { 0.0  0.01  0.02      	0.200001  800.0 }  
                                 # -values { 0.0	   0   5.4675e-4  	0.0       0  }   }  {#10.935e-4 
	# # 轮子侧向力
	# for {set i 1} {$i<=4} {incr i 1} {
	 # load [expr $i+2000]  0  [expr ($Mw+$Ma)*$g]  0   0 0 0;
	# }
	# #load 2001  0  [expr $Mw*$g]  0   0 0 0;

# }

# pattern Plain 3 { Series          -time  { 0.0  0.01 0.02   0.02001   0.04   0.08  0.1 }  
                                 # -values { 0	 0    0     0         10   10   0}   }  {
	# # # 轮子侧向力
	# # for {set i 1} {$i<=4} {incr i 1} {
		# # load [expr $i+2000]  0  [expr ($Mw+$Ma)*$g]  0   0 0 0;
	# # }
	# load 603  0  [expr $Mw*$g]  0   0 0 0;

# }




# # 车上的风荷载#                                0                    1                                     2                                     3                                   4                                             5                                      6                                     7                                     8                                     9                                       10                
# #侧力#                               100     0.0  0.02   0.468  0.941   1.227  1.364  1.467  1.572  1.720  1.987  2.468  2.934 10000
     # #                               60      0    0.0333    0.7800    1.5683    2.0450    2.2733    2.4450    2.6200    2.8667    3.3117    4.1133    4.8900
# pattern Plain 3002022 { Series 	-time  		{0    0.02   0.468  0.941   1.227  1.364  1.467  1.572  1.720  1.987  2.468  2.934 10000}
								# -values 	{0.0  0.0   0.5901  0.5946 0.6421 0.7583  1.00   0.7583  0.6374  0.5949  0.5901  0.00  0.00} }  {

	# load   603   0.0 [expr 41666*0.1] 0.0 0.0 0.0 0.0
	
	# }
# #升力
# pattern Plain 3002023 { Series 	-time  		{ 0.0  0.02   0.468  0.941   1.227  1.364  1.467  1.572  1.720  1.987  2.468  2.934 10000}
								# -values 	{0.0  0.0   0.5901  0.5946 0.6421 0.7583  1.00   0.7583  0.6374  0.5949  0.5901  0.00  0.00} }  {

	# load   603   0.0  0.0 [expr 41666*0.1] 0.0 0.0 0.0
	
	# }
	# puts " 154"
# #倾覆力矩
# pattern Plain 3002024 { Series 	-time  		{ 0.0  0.02   0.468  0.941   1.227  1.364  1.467  1.572  1.720  1.987  2.468  2.934 10000}
								# -values 	{0.0  0.0   0.5901  0.5946 0.6421 0.7583  1.00   0.7583  0.6374  0.5949  0.5901  0.00  0.00} }  {

	# load   603   0.0  0.0  0.0 [expr -416660*0.1] 0.0 0.0
	
	# }

recorder Node -file TTB_original/W1DispL.txt		-time 	-node 1 -precision 16  -dof 1 2 3 4 6  disp;
recorder Node -file TTB_original/W1VelL.txt    	-time 	-node 1 -precision 16  -dof 1 2 3 4 6  vel; 
recorder Node -file TTB_original/W1AccelL.txt 	-time 	-node 1 -precision 16  -dof 1 2 3 4 6 accel;

recorder Node -file TTB_original/W2DispL.txt		-time 	-node 2 -precision 16  -dof 1 2 3 4 6  disp;
recorder Node -file TTB_original/W2VelL.txt    	-time 	-node 2 -precision 16  -dof 1 2 3 4 6  vel; 
recorder Node -file TTB_original/W2AccelL.txt 	-time 	-node 2 -precision 16  -dof 1 2 3 4 6 accel;

recorder Node -file TTB_original/W3DispL.txt		-time 	-node 3 -precision 16  -dof 1 2 3 4 6  disp;
recorder Node -file TTB_original/W3VelL.txt    	-time 	-node 3 -precision 16  -dof 1 2 3 4 6  vel; 
recorder Node -file TTB_original/W3AccelL.txt 	-time 	-node 3 -precision 16  -dof 1 2 3 4 6 accel;

recorder Node -file TTB_original/W4DispL.txt		-time 	-node 4 -precision 16  -dof 1 2 3 4 6  disp;
recorder Node -file TTB_original/W4VelL.txt    	-time 	-node 4 -precision 16  -dof 1 2 3 4 6  vel; 
recorder Node -file TTB_original/W4AccelL.txt 	-time 	-node 4 -precision 16  -dof 1 2 3 4 6 accel;

recorder Node -file TTB_original/W1001DispR.txt  	-time 	-node 1001 -precision 16  -dof 1 2 3 4 6  disp;
recorder Node -file TTB_original/W1001VelR.txt   	-time 	-node 1001 -precision 16  -dof 1 2 3 4 6  vel; 
recorder Node -file TTB_original/W1001AccelR.txt 	-time 	-node 1001 -precision 16  -dof 1 2 3 4 6 accel;

recorder Node -file TTB_original/W1002DispR.txt  	-time 	-node 1002 -precision 16  -dof 1 2 3 4 6  disp;
recorder Node -file TTB_original/W1002VelR.txt   	-time 	-node 1002 -precision 16  -dof 1 2 3 4 6  vel; 
recorder Node -file TTB_original/W1002AccelR.txt 	-time 	-node 1002 -precision 16  -dof 1 2 3 4 6 accel;

recorder Node -file TTB_original/W1003DispR.txt  	-time 	-node 1003 -precision 16  -dof 1 2 3 4 6  disp;
recorder Node -file TTB_original/W1003VelR.txt   	-time 	-node 1003 -precision 16  -dof 1 2 3 4 6  vel; 
recorder Node -file TTB_original/W1003AccelR.txt 	-time 	-node 1003 -precision 16  -dof 1 2 3 4 6 accel;

recorder Node -file TTB_original/W1004DispR.txt  	-time 	-node 1004 -precision 16  -dof 1 2 3 4 6  disp;
recorder Node -file TTB_original/W1004VelR.txt   	-time 	-node 1004 -precision 16  -dof 1 2 3 4 6  vel; 
recorder Node -file TTB_original/W1004AccelR.txt 	-time 	-node 1004 -precision 16  -dof 1 2 3 4 6 accel;

recorder Node -file TTB_original/W2001Disp.txt  	-time 	-node 2001 -precision 16  -dof 1 2 3 4 6  disp;
recorder Node -file TTB_original/W2001Vel.txt   	-time 	-node 2001 -precision 16  -dof 1 2 3 4 6  vel; 
recorder Node -file TTB_original/W2001Accel.txt 	-time 	-node 2001 -precision 16  -dof 1 2 3 4 6 accel;

recorder Node -file TTB_original/W2002Disp.txt  	-time 	-node 2002 -precision 16  -dof 1 2 3 4 6  disp;
recorder Node -file TTB_original/W2002Vel.txt   	-time 	-node 2002 -precision 16  -dof 1 2 3 4 6  vel; 
recorder Node -file TTB_original/W2002Accel.txt 	-time 	-node 2002 -precision 16  -dof 1 2 3 4 6 accel;

recorder Node -file TTB_original/W2003Disp.txt  	-time 	-node 2003 -precision 16  -dof 1 2 3 4 6  disp;
recorder Node -file TTB_original/W2003Vel.txt   	-time 	-node 2003 -precision 16  -dof 1 2 3 4 6  vel; 
recorder Node -file TTB_original/W2003Accel.txt 	-time 	-node 2003 -precision 16  -dof 1 2 3 4 6 accel;

recorder Node -file TTB_original/W2004Disp.txt  	-time 	-node 2004 -precision 16  -dof 1 2 3 4 6  disp;
recorder Node -file TTB_original/W2004Vel.txt   	-time 	-node 2004 -precision 16  -dof 1 2 3 4 6  vel; 
recorder Node -file TTB_original/W2004Accel.txt 	-time 	-node 2004 -precision 16  -dof 1 2 3 4 6 accel;

recorder Element -file TTB_original/SpringEleFL1.txt   -time -ele 1 -precision 16   localForce;
recorder Element -file TTB_original/SpringEleFL2.txt   -time -ele 2 -precision 16   localForce;
recorder Element -file TTB_original/SpringEleFL3.txt   -time -ele 3 -precision 16   localForce;
recorder Element -file TTB_original/SpringEleFL4.txt   -time -ele 4 -precision 16   localForce;

recorder Element -file TTB_original/SpringEleFL1001.txt   -time -ele 1001 -precision 16   localForce;
recorder Element -file TTB_original/SpringEleFL1002.txt   -time -ele 1002 -precision 16   localForce;
recorder Element -file TTB_original/SpringEleFL1003.txt   -time -ele 1003 -precision 16   localForce;
recorder Element -file TTB_original/SpringEleFL1004.txt   -time -ele 1004 -precision 16   localForce;

recorder Node -file TTB_original/bogieDisp.txt  -time -node 501 502 -precision 16 -dof 1 2 3 4 5 6 disp;
recorder Node -file TTB_original/bogieVel.txt   -time -node 501 502 -precision 16 -dof 1 2 3 4 5 6 vel;
recorder Node -file TTB_original/bogieAccel.txt -time -node 501 502 -precision 16 -dof 1 2 3 4 5 6 accel;

recorder Element -file TTB_original/SpringEleF2L.txt   -time -ele  301  302  -precision 16   localForce;
recorder Element -file TTB_original/SpringEleF2R.txt   -time -ele  1301 1302 -precision 16   localForce;

recorder Node -file TTB_original/bodyDisp.txt   -time -node 603 -precision 16  -dof 1 2 3 4 5 6 disp;
recorder Node -file TTB_original/bodyVel.txt    -time -node 603 -precision 16  -dof 1 2 3 4 5 6 vel;
recorder Node -file TTB_original/bodyAccel.txt  -time -node 603 -precision 16  -dof 1 2 3 4 5 6 accel;

recorder Node -file TTB_original/span1Disp.txt	      -time 	-node [expr 40000+($N_per_span+2)/2] -precision 16  -dof 1 2 3 4 5 6  disp;
recorder Node -file TTB_original/span2Disp.txt    	  -time 	-node [expr 40000+(3*$N_per_span+4)/2] -precision 16  -dof 1 2 3 4 5 6  disp; 
recorder Node -file TTB_original/span3Disp.txt    	  -time 	-node [expr 40000+(5*$N_per_span+6)/2] -precision 16  -dof 1 2 3 4 5 6  disp; 
recorder Node -file TTB_original/span4Disp.txt    	  -time 	-node [expr 40000+(7*$N_per_span+8)/2] -precision 16  -dof 1 2 3 4 5 6  disp; 
recorder Node -file TTB_original/span5Disp.txt    	  -time 	-node [expr 40000+(9*$N_per_span+10)/2] -precision 16  -dof 1 2 3 4 5 6  disp; 
recorder Node -file TTB_original/span6Disp.txt    	  -time 	-node [expr 40000+(11*$N_per_span+12)/2] -precision 16  -dof 1 2 3 4 5 6  disp; 
recorder Node -file TTB_original/span7Disp.txt    	  -time 	-node [expr 40000+(13*$N_per_span+14)/2] -precision 16  -dof 1 2 3 4 5 6  disp; 

recorder Node -file TTB_original/rail1Disp_left.txt	      -time 	-node [expr 10011+($N_per_span+2)/2] -precision 16  -dof 1 2 3 4 5 6  disp;
recorder Node -file TTB_original/rail2Disp_left.txt    	  -time 	-node [expr 10011+(3*$N_per_span+4)/2] -precision 16  -dof 1 2 3 4 5 6  disp; 
recorder Node -file TTB_original/rail3Disp_left.txt    	  -time 	-node [expr 10011+(5*$N_per_span+6)/2] -precision 16  -dof 1 2 3 4 5 6  disp; 
recorder Node -file TTB_original/rail4Disp_left.txt    	  -time 	-node [expr 10011+(7*$N_per_span+8)/2] -precision 16  -dof 1 2 3 4 5 6  disp; 
recorder Node -file TTB_original/rail5Disp_left.txt    	  -time 	-node [expr 10011+(9*$N_per_span+10)/2] -precision 16  -dof 1 2 3 4 5 6  disp; 
recorder Node -file TTB_original/rail6Disp_left.txt    	  -time 	-node [expr 10011+(11*$N_per_span+12)/2] -precision 16  -dof 1 2 3 4 5 6  disp; 
recorder Node -file TTB_original/rail7Disp_left.txt    	  -time 	-node [expr 10011+(13*$N_per_span+14)/2] -precision 16  -dof 1 2 3 4 5 6  disp; 

recorder Node -file TTB_original/rail1Disp_right.txt	      -time 	-node [expr 50011+($N_per_span+2)/2] -precision 16  -dof 1 2 3 4 5 6  disp;
recorder Node -file TTB_original/rail2Disp_right.txt    	  -time 	-node [expr 50011+(3*$N_per_span+4)/2] -precision 16  -dof 1 2 3 4 5 6  disp; 
recorder Node -file TTB_original/rail3Disp_right.txt    	  -time 	-node [expr 50011+(5*$N_per_span+6)/2] -precision 16  -dof 1 2 3 4 5 6  disp; 
recorder Node -file TTB_original/rail4Disp_right.txt    	  -time 	-node [expr 50011+(7*$N_per_span+8)/2] -precision 16  -dof 1 2 3 4 5 6  disp; 
recorder Node -file TTB_original/rail5Disp_right.txt    	  -time 	-node [expr 50011+(9*$N_per_span+10)/2] -precision 16  -dof 1 2 3 4 5 6  disp; 
recorder Node -file TTB_original/rail6Disp_right.txt    	  -time 	-node [expr 50011+(11*$N_per_span+12)/2] -precision 16  -dof 1 2 3 4 5 6  disp; 
recorder Node -file TTB_original/rail7Disp_right.txt    	  -time 	-node [expr 50011+(13*$N_per_span+14)/2] -precision 16  -dof 1 2 3 4 5 6  disp; 


recorder Node -file TTB_original/sleeper1Disp_left.txt	      -time 	-node [expr 2100011+($N_per_span+2)/2] -precision 16  -dof 1 2 3 4 5 6  disp;
recorder Node -file TTB_original/sleeper2Disp_left.txt    	  -time 	-node [expr 2100011+(3*$N_per_span+4)/2] -precision 16  -dof 1 2 3 4 5 6  disp; 
recorder Node -file TTB_original/sleeper3Disp_left.txt    	  -time 	-node [expr 2100011+(5*$N_per_span+6)/2] -precision 16  -dof 1 2 3 4 5 6  disp; 
recorder Node -file TTB_original/sleeper4Disp_left.txt    	  -time 	-node [expr 2100011+(7*$N_per_span+8)/2] -precision 16  -dof 1 2 3 4 5 6  disp; 
recorder Node -file TTB_original/sleeper5Disp_left.txt    	  -time 	-node [expr 2100011+(9*$N_per_span+10)/2] -precision 16  -dof 1 2 3 4 5 6  disp; 
recorder Node -file TTB_original/sleeper6Disp_left.txt    	  -time 	-node [expr 2100011+(11*$N_per_span+12)/2] -precision 16  -dof 1 2 3 4 5 6  disp; 
recorder Node -file TTB_original/sleeper7Disp_left.txt    	  -time 	-node [expr 2100011+(13*$N_per_span+14)/2] -precision 16  -dof 1 2 3 4 5 6  disp; 

recorder Node -file TTB_original/sleeper1Disp_right.txt	      -time 	-node [expr 2500011+($N_per_span+2)/2] -precision 16  -dof 1 2 3 4 5 6  disp;
recorder Node -file TTB_original/sleeper2Disp_right.txt    	  -time 	-node [expr 2500011+(3*$N_per_span+4)/2] -precision 16  -dof 1 2 3 4 5 6  disp; 
recorder Node -file TTB_original/sleeper3Disp_right.txt    	  -time 	-node [expr 2500011+(5*$N_per_span+6)/2] -precision 16  -dof 1 2 3 4 5 6  disp; 
recorder Node -file TTB_original/sleeper4Disp_right.txt    	  -time 	-node [expr 2500011+(7*$N_per_span+8)/2] -precision 16  -dof 1 2 3 4 5 6  disp; 
recorder Node -file TTB_original/sleeper5Disp_right.txt    	  -time 	-node [expr 2500011+(9*$N_per_span+10)/2] -precision 16  -dof 1 2 3 4 5 6  disp; 
recorder Node -file TTB_original/sleeper6Disp_right.txt    	  -time 	-node [expr 2500011+(11*$N_per_span+12)/2] -precision 16  -dof 1 2 3 4 5 6  disp; 
recorder Node -file TTB_original/sleeper7Disp_right.txt    	  -time 	-node [expr 2500011+(13*$N_per_span+14)/2] -precision 16  -dof 1 2 3 4 5 6  disp; 

recorder Node -file TTB_original/pier72002.txt    	  -time 	-node 72002 -precision 16  -dof 1 2 3 4 5 6  disp; 
recorder Node -file TTB_original/pier72005.txt    	  -time 	-node 72005 -precision 16  -dof 1 2 3 4 5 6  disp; 
recorder Node -file TTB_original/pier72001.txt    	  -time 	-node 72001 -precision 16  -dof 1 2 3 4 5 6  disp; 
recorder Node -file TTB_original/pier72003.txt    	  -time 	-node 72003 -precision 16  -dof 1 2 3 4 5 6  disp; 

recorder Node -file TTB_original/pier73002.txt    	  -time 	-node 73002 -precision 16  -dof 1 2 3 4 5 6  disp; 
recorder Node -file TTB_original/pier73005.txt    	  -time 	-node 73005 -precision 16  -dof 1 2 3 4 5 6  disp; 
recorder Node -file TTB_original/pier73001.txt    	  -time 	-node 73001 -precision 16  -dof 1 2 3 4 5 6  disp; 
recorder Node -file TTB_original/pier73003.txt    	  -time 	-node 73003 -precision 16  -dof 1 2 3 4 5 6  disp; 

recorder Node -file TTB_original/pier74002.txt    	  -time 	-node 74002 -precision 16  -dof 1 2 3 4 5 6  disp; 
recorder Node -file TTB_original/pier74005.txt    	  -time 	-node 74005 -precision 16  -dof 1 2 3 4 5 6  disp; 
recorder Node -file TTB_original/pier74001.txt    	  -time 	-node 74001 -precision 16  -dof 1 2 3 4 5 6  disp; 
recorder Node -file TTB_original/pier74003.txt    	  -time 	-node 74003 -precision 16  -dof 1 2 3 4 5 6  disp; 

recorder Node -file TTB_original/pier75002.txt    	  -time 	-node 75002 -precision 16  -dof 1 2 3 4 5 6  disp; 
recorder Node -file TTB_original/pier75005.txt    	  -time 	-node 75005 -precision 16  -dof 1 2 3 4 5 6  disp; 
recorder Node -file TTB_original/pier75001.txt    	  -time 	-node 75001 -precision 16  -dof 1 2 3 4 5 6  disp; 
recorder Node -file TTB_original/pier75003.txt    	  -time 	-node 75003 -precision 16  -dof 1 2 3 4 5 6  disp; 

recorder Node -file TTB_original/pier76002.txt    	  -time 	-node 76002 -precision 16  -dof 1 2 3 4 5 6  disp; 
recorder Node -file TTB_original/pier76005.txt    	  -time 	-node 76005 -precision 16  -dof 1 2 3 4 5 6  disp; 
recorder Node -file TTB_original/pier76001.txt    	  -time 	-node 76001 -precision 16  -dof 1 2 3 4 5 6  disp; 
recorder Node -file TTB_original/pier76003.txt    	  -time 	-node 76003 -precision 16  -dof 1 2 3 4 5 6  disp; 

recorder Node -file TTB_original/pier77002.txt    	  -time 	-node 77002 -precision 16  -dof 1 2 3 4 5 6  disp; 
recorder Node -file TTB_original/pier77005.txt    	  -time 	-node 77005 -precision 16  -dof 1 2 3 4 5 6  disp; 
recorder Node -file TTB_original/pier77001.txt    	  -time 	-node 77001 -precision 16  -dof 1 2 3 4 5 6  disp; 
recorder Node -file TTB_original/pier77003.txt    	  -time 	-node 77003 -precision 16  -dof 1 2 3 4 5 6  disp; 
