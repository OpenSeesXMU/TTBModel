 #==============================================
#      Created by Jinghao Pan from XMU
#      |units: m、kg、sec、N、Pa    |
# #====================================================    
global N_span N_per_span NodeIDLeft_12 NodeIDRight_12 DataB Ar Gr Iry Er Jr Irz mrail Lele g wb miuRail zr Nnode transfRail;
# ============================= 54
set N_span 7;
set N_per_span 54 ;# * | *  *  *  * | *  *  *  * | *  *  *  * | *  如图 N_per_span=3
set N_per_Node [expr $N_per_span+1]
set Lele [expr 32.6/($N_per_span+1)]; 
set Nnode [expr $N_per_Node*$N_span];#不包含两端的节点
set zr 0.15;
set wb 1.505;# 轨距1435mm + 2*轨距测点至轨截面中心横向距离35.5mm
set N_spring 10
set N_E 1
set N_E_bridge 1
set N_spring_bridge 1000
#unset $NodeIDRight_12

#前地基部分            $i<=[expr $N_per_span+1
for {set i 1} {$i<=[expr $N_per_span+1]} {incr i 1} {
node [expr $i+10000 ]  [expr $Lele*($i-1)] [expr -$wb/2]  [expr -$zr] 
lappend NodeIDLeft_12 [expr $i+10000]
node [expr $i+50000 ]  [expr $Lele*($i-1)] [expr  $wb/2]  [expr -$zr] 
lappend NodeIDRight_12 [expr $i+50000]
}

#桥梁左侧的轨道节点
node [expr 10001+$N_per_Node] 32.6 [expr -$wb/2]  [expr -$zr] 
lappend NodeIDLeft_12 [expr 10001+$N_per_Node]
node [expr 50001+$N_per_Node] 32.6 [expr $wb/2]  [expr -$zr] 
lappend NodeIDRight_12 [expr 50001+$N_per_Node]
for {set i 2} {$i<=[expr $Nnode-1]} {incr i 1} {
#左边轨道
node [expr $i+10000+$N_per_Node] [expr $Lele*1.5+($i-2)*$Lele+32.6] [expr -$wb/2]  [expr -$zr] 
lappend NodeIDLeft_12 [expr $i+10000+$N_per_Node]
#右边轨道
node [expr $i+50000+$N_per_Node] [expr $Lele*1.5+($i-2)*$Lele+32.6] [expr $wb/2]  [expr -$zr] 
lappend NodeIDRight_12 [expr $i+50000+$N_per_Node]
}
node [expr 10000+$Nnode+$N_per_Node] [expr $Lele*1.5*2+($Nnode-3)*$Lele+32.6] [expr -$wb/2]  [expr -$zr]
lappend NodeIDLeft_12 [expr 10000+$Nnode+$N_per_Node]
node [expr 50000+$Nnode+$N_per_Node] [expr $Lele*1.5*2+($Nnode-3)*$Lele+32.6] [expr  $wb/2]  [expr -$zr] 
lappend NodeIDRight_12 [expr 50000+$Nnode+$N_per_Node]

#后地基部分
for {set i 1} {$i<=[expr $N_per_span+1]} {incr i 1} {
node [expr $i+10000+$Nnode+$N_per_Node ]  [expr $Lele*($i)+$Lele*1.5*2+($Nnode-3)*$Lele+32.6] [expr -$wb/2]  [expr -$zr]
 lappend NodeIDLeft_12 [expr $i+10000+$Nnode+$N_per_Node ]
node [expr $i+50000+$Nnode+$N_per_Node ]  [expr $Lele*($i)+$Lele*1.5*2+($Nnode-3)*$Lele+32.6] [expr  $wb/2]  [expr -$zr]
 lappend NodeIDRight_12 [expr $i+50000+$Nnode+$N_per_Node ]
}

#puts "$NodeIDRight_12"


# puts "$NodeIDRight_12"
#约束轨道绕x方向的转动
for {set i 1} {$i<=[expr $Nnode+$N_per_Node*2-2]} {incr i 1} {
fix [expr $i+10001] 1 0 0 1 0 1;#1 0 0 1 0 1
fix [expr $i+50001] 1 0 0 1 0 1;
}

# #桥梁右侧的轨道节点

# #前基地部分
# for {set i 1} {$i<=[expr $N_per_span+1]} {incr i 1} {
# node [expr $i+110000 ]  [expr $Lele*($i-1)] [expr 2.3*2-$wb/2]  [expr -$zr] 
# node [expr $i+510000 ]  [expr $Lele*($i-1)] [expr 2.3*2+$wb/2]  [expr -$zr] 
# }
# node [expr 110001+$N_per_Node] 32.6 [expr 2.3*2-$wb/2]  [expr -$zr] 
# node [expr 510001+$N_per_Node] 32.6 [expr 2.3*2+$wb/2]  [expr -$zr] 
# for {set i 2} {$i<=[expr $Nnode-1]} {incr i 1} {
# #左边轨道
# node [expr $i+110000+$N_per_Node] [expr $Lele*1.5+($i-2)*$Lele+32.6] [expr 2.3*2-$wb/2]  [expr -$zr] 
# #右边轨道
# node [expr $i+510000+$N_per_Node] [expr $Lele*1.5+($i-2)*$Lele+32.6] [expr 2.3*2+$wb/2]  [expr -$zr] 
# }
# node [expr 110000+$Nnode+$N_per_Node] [expr $Lele*1.5*2+($Nnode-3)*$Lele+32.6] [expr  2.3*2-$wb/2]  [expr -$zr]
# node [expr 510000+$Nnode+$N_per_Node] [expr $Lele*1.5*2+($Nnode-3)*$Lele+32.6] [expr  2.3*2+$wb/2]  [expr -$zr] 
# #后基地部分
# for {set i 1} {$i<=[expr $N_per_span+1]} {incr i 1} {
# node [expr $i+110000+$Nnode+$N_per_Node ]  [expr $Lele*($i)+$Lele*1.5*2+($Nnode-3)*$Lele+32.6] [expr 2.3*2-$wb/2]  [expr -$zr] 
# node [expr $i+510000+$Nnode+$N_per_Node ]  [expr $Lele*($i)+$Lele*1.5*2+($Nnode-3)*$Lele+32.6] [expr 2.3*2+$wb/2]  [expr -$zr] 
# }

# #约束轨道绕x方向的转动
# for {set i 1} {$i<=[expr $Nnode+$N_per_Node*2-2]} {incr i 1} {
# fix [expr $i+110001] 1 0 0 1 0 1;
# fix [expr $i+510001] 1 0 0 1 0 1;
# }


# --------------------------------------------------------------轨枕节点
#桥梁左侧的轨枕节点
#前基地部分
for {set i 1} {$i<=[expr $N_per_span+1]} {incr i 1} {
node [expr $i+2100000 ] [expr $Lele*($i-1)] [expr -$wb/2]  -0.287 
node [expr $i+2500000 ] [expr $Lele*($i-1)] [expr  $wb/2]  -0.287 
}


node [ expr 2100001+$N_per_Node] 32.6 [expr -$wb/2]  -0.287 
node [ expr 2500001+$N_per_Node] 32.6 [expr $wb/2]  -0.287 
for {set i 2} {$i<=[expr $Nnode-1]} {incr i 1} {
#左边轨枕
node [expr $i+2100000+$N_per_Node] [expr $Lele*1.5+($i-2)*$Lele+32.6] [expr -$wb/2]  -0.287 
#右边轨枕
node [expr $i+2500000+$N_per_Node] [expr $Lele*1.5+($i-2)*$Lele+32.6] [expr $wb/2]  -0.287 
}
node [expr 2100000+$Nnode+$N_per_Node] [expr $Lele*1.5*2+($Nnode-3)*$Lele+32.6] [expr -$wb/2]  -0.287 
node [expr 2500000+$Nnode+$N_per_Node] [expr $Lele*1.5*2+($Nnode-3)*$Lele+32.6] [expr  $wb/2]  -0.287 
#后地基部分
for {set i 1} {$i<=[expr $N_per_span+1]} {incr i 1} {
node [expr $i+2100000+$Nnode+$N_per_Node ]  [expr $Lele*($i)+$Lele*1.5*2+($Nnode-3)*$Lele+32.6] [expr -$wb/2]  -0.287
node [expr $i+2500000+$Nnode+$N_per_Node ]  [expr $Lele*($i)+$Lele*1.5*2+($Nnode-3)*$Lele+32.6] [expr  $wb/2]  -0.287
}



# # puts "$NodeIDRight_12"
# #约束轨道绕x方向的转动
# for {set i 1} {$i<=[expr $Nnode]} {incr i 1} {
# fix [expr $i+2100000] 1 1 1 1 1 1;
# fix [expr $i+2500000] 1 1 1 1 1 1;
# }


# #桥梁右侧的轨枕节点
# #前基地部分
# for {set i 1} {$i<=[expr $N_per_span+1]} {incr i 1} {
# node [expr $i+2110000 ] [expr $Lele*($i-1)] [expr 2.3*2-$wb/2]  -0.287 
# node [expr $i+2510000 ] [expr $Lele*($i-1)] [expr 2.3*2+$wb/2]  -0.287 
# }
# node [expr 2110001+$N_per_Node] 32.6 [expr 2.3*2-$wb/2]  -0.287 
# node [expr 2510001+$N_per_Node] 32.6 [expr 2.3*2+$wb/2]  -0.287 
# for {set i 2} {$i<=[expr $Nnode-1]} {incr i 1} {
# #左边轨枕
# node [expr $i+2110000+$N_per_Node] [expr $Lele*1.5+($i-2)*$Lele+32.6] [expr 2.3*2-$wb/2]  -0.287  
# #右边轨枕
# node [expr $i+2510000+$N_per_Node] [expr $Lele*1.5+($i-2)*$Lele+32.6] [expr 2.3*2+$wb/2]  -0.287  
# }
# node [expr 2110000+$Nnode+$N_per_Node] [expr $Lele*1.5*2+($Nnode-3)*$Lele+32.6] [expr 2.3*2-$wb/2]  -0.287 
# node [expr 2510000+$Nnode+$N_per_Node] [expr $Lele*1.5*2+($Nnode-3)*$Lele+32.6] [expr  2.3*2+$wb/2]  -0.287 
# #后基地部分
# for {set i 1} {$i<=[expr $N_per_span+1]} {incr i 1} {
# node [expr $i+2110000+$Nnode+$N_per_Node ] [expr $Lele*($i)+$Lele*1.5*2+($Nnode-3)*$Lele+32.6] [expr 2.3*2-$wb/2]  -0.287 
# node [expr $i+2510000+$Nnode+$N_per_Node ] [expr $Lele*($i)+$Lele*1.5*2+($Nnode-3)*$Lele+32.6] [expr 2.3*2+$wb/2]  -0.287 
# }

#固定侧面节点
fix 10001 1 1 1 1 1 1;
fix 50001 1 1 1 1 1 1;
fix [expr $Nnode+10000+$N_per_Node*2] 1 1 1 1 1 1;
fix [expr $Nnode+50000+$N_per_Node*2] 1 1 1 1 1 1;

# fix 110001 1 1 1 1 1 1;
# fix 510001 1 1 1 1 1 1;
# fix [expr $Nnode+110000+$N_per_Node*2] 1 1 1 1 1 1;
# fix [expr $Nnode+510000+$N_per_Node*2] 1 1 1 1 1 1;

# #固定轨枕节点的转角
# for {set i [expr $N_per_Node+1]} {$i<=[expr $Nnode+$N_per_Node]} {incr i 1} {
# fix  [expr $i+2100000 ] 1 0 0 1 1 1
# fix  [expr $i+2500000 ] 1 0 0 1 1 1
# fix  [expr $i+2110000 ] 1 0 0 1 1 1 
# fix  [expr $i+2510000 ] 1 0 0 1 1 1 
# }
# puts "[expr $N_per_Node+1]"
# puts "[expr $Nnode+$N_per_Node]"


# #固定两端的地基部分
# for {set i 1} {$i<=[expr $N_per_span+1]} {incr i 1} {
# fix  [expr $i+2100000 ] 1 1 1 1 1 1
# fix  [expr $i+2500000 ] 1 1 1 1 1 1
# fix  [expr $i+2100000+$Nnode+$N_per_Node ] 1 1 1 1 1 1
# fix  [expr $i+2500000+$Nnode+$N_per_Node ] 1 1 1 1 1 1
# fix  [expr $i+2110000 ] 1 1 1 1 1 1
# fix  [expr $i+2510000 ] 1 1 1 1 1 1
# fix  [expr $i+2110000+$Nnode+$N_per_Node ] 1 1 1 1 1 1
# fix  [expr $i+2510000+$Nnode+$N_per_Node ] 1 1 1 1 1 1
# }

#固定轨枕节点的转角
for {set i 1} {$i<=[expr $Nnode+$N_per_Node*2]} {incr i 1} {
fix  [expr $i+2100000 ] 0 0 0 1 1 1
fix  [expr $i+2500000 ] 0 0 0 1 1 1
# fix  [expr $i+2110000 ] 0 0 0 1 1 1 
# fix  [expr $i+2510000 ] 0 0 0 1 1 1 
}
puts "123456789"
#固定两端的地基部分
for {set i 1} {$i<=[expr $N_per_span+1]} {incr i 1} {
fix  [expr $i+2100000 ] 1 1 1 0 0 0 
fix  [expr $i+2500000 ] 1 1 1 0 0 0
fix  [expr $i+2100000+$Nnode+$N_per_Node ] 1 1 1 0 0 0
fix  [expr $i+2500000+$Nnode+$N_per_Node ] 1 1 1 0 0 0
# fix  [expr $i+2110000 ] 1 1 1 0 0 0
# fix  [expr $i+2510000 ] 1 1 1 0 0 0
# fix  [expr $i+2110000+$Nnode+$N_per_Node ] 1 1 1 0 0 0
# fix  [expr $i+2510000+$Nnode+$N_per_Node ] 1 1 1 0 0 0
}


# fix 2100001 1 1 1 1 1 1;
# fix 2500001 1 1 1 1 1 1;
# fix [expr $Nnode+2100000] 1 1 1 1 1 1;
# fix [expr $Nnode+2500000] 1 1 1 1 1 1;

# fix 2110001 1 1 1 1 1 1;
# fix 2510001 1 1 1 1 1 1;
# fix [expr $Nnode+2110000] 1 1 1 1 1 1;
# fix [expr $Nnode+2510000] 1 1 1 1 1 1;






# # --------------------------------------------------------------道床节点
# #桥梁左侧的道床节点
# node 3100001 0 [expr -$wb/2]  -0.502 
# node 3500001 0 [expr $wb/2]  -0.502 
# for {set i 2} {$i<=[expr $Nnode-1]} {incr i 1} {
# #左边道床
# node [expr $i+3100000] [expr $Lele*1.5+($i-2)*$Lele] [expr -$wb/2]  -0.502 
# #右边道床
# node [expr $i+3500000] [expr $Lele*1.5+($i-2)*$Lele] [expr $wb/2]  -0.502 
# }
# node [expr 3100000+$Nnode] [expr $Lele*1.5*2+($Nnode-3)*$Lele] [expr -$wb/2]  -0.502 
# node [expr 3500000+$Nnode] [expr $Lele*1.5*2+($Nnode-3)*$Lele] [expr  $wb/2]  -0.502 

# for {set i 1} {$i<=$Nnode} {incr i 1} {
# fix [expr 3100000+$i] 1 1 1  1 1 1;
# fix [expr 3500000+$i] 1 1 1  1 1 1;
# }

# #桥梁右侧的道床节点
# node 3110001 0 [expr 2.3*2-$wb/2]  -0.502 
# node 3510001 0 [expr 2.3*2+$wb/2]  -0.502 
# for {set i 2} {$i<=[expr $Nnode-1]} {incr i 1} {
# #左边道床
# node [expr $i+3110000] [expr $Lele*1.5+($i-2)*$Lele] [expr 2.3*2-$wb/2]  -0.502  
# #右边道床
# node [expr $i+3510000] [expr $Lele*1.5+($i-2)*$Lele] [expr 2.3*2+$wb/2]  -0.502  
# }
# node [expr 3110000+$Nnode] 228.2 [expr 2.3*2-$wb/2]  -0.502 
# node [expr 3510000+$Nnode] 228.2 [expr  2.3*2+$wb/2]  -0.502 
# # --------------------------------------------------------------主梁节点
node 40001   32.6   2.3  -1.859
 for {set i 2} {$i<=[expr $Nnode-1]} {incr i 1} {
node [expr $i+40000] [expr $Lele*1.5+($i-2)*$Lele+32.6] 2.3  -1.859 
}
node [expr 40000+$Nnode] [expr 32.6*($N_span+1)]  2.3  -1.859

# #固定桥梁节点转角
# for {set i 1} {$i<=[expr $Nnode]} {incr i 1} {
# fix [expr 40000+$i] 1 0 0  1 0 1;
# }

# # --------------------------------------------------------------桥墩节点
#第一截面                    1.3
node 71001 	32.6   [expr 2.3+1.6]   [expr -1.859-1.543]
node 71002 	32.6   [expr 2.3-1.6]   [expr -1.859-1.543]
node 71003 	32.6   [expr 2.3+1.6]   [expr -1.859-1.543-0.2]
node 71005 	32.6   [expr 2.3-1.6]   [expr -1.859-1.543-0.2]

for {set i 1} {$i<=[expr $N_span-1]} {incr i 1} {
node [expr 71001+1000*$i] 	[expr 32.6*$i-$Lele/2+32.6]   [expr 2.3+1.6]   [expr -1.859-1.543]
node [expr 71002+1000*$i] 	[expr 32.6*$i-$Lele/2+32.6]   [expr 2.3-1.6]   [expr -1.859-1.543]
node [expr 71003+1000*$i] 	[expr 32.6*$i-$Lele/2+32.6]   [expr 2.3+1.6]   [expr -1.859-1.543-0.2]
node [expr 71005+1000*$i] 	[expr 32.6*$i-$Lele/2+32.6]   [expr 2.3-1.6]   [expr -1.859-1.543-0.2]
									   
node [expr 71004+1000*$i] 	[expr 32.6*$i+32.6  ]         2.3        [expr -1.859-1.543-0.2-0.2]
                         
node [expr 71011+1000*$i] 	[expr 32.6*$i+$Lele/2+32.6]   [expr 2.3+1.6]   [expr -1.859-1.543]
node [expr 71012+1000*$i] 	[expr 32.6*$i+$Lele/2+32.6]   [expr 2.3-1.6]   [expr -1.859-1.543]
node [expr 71013+1000*$i] 	[expr 32.6*$i+$Lele/2+32.6]   [expr 2.3+1.6]   [expr -1.859-1.543-0.2]
node [expr 71015+1000*$i] 	[expr 32.6*$i+$Lele/2+32.6]   [expr 2.3-1.6]   [expr -1.859-1.543-0.2]
}



#末截面
node [expr 70001+ ($N_span+1)*1000]	    [expr 32.6*$N_span+32.6]   [expr 2.3+1.6]   [expr -1.859-1.543]
node [expr 70002+ ($N_span+1)*1000] 	[expr 32.6*$N_span+32.6]   [expr 2.3-1.6]   [expr -1.859-1.543]
node [expr 70003+ ($N_span+1)*1000] 	[expr 32.6*$N_span+32.6]   [expr 2.3+1.6]   [expr -1.859-1.543-0.2]
node [expr 70005+ ($N_span+1)*1000] 	[expr 32.6*$N_span+32.6]   [expr 2.3-1.6]   [expr -1.859-1.543-0.2]

# for {set i 1} {$i<=6} {incr i 1} {
# fix [expr 71003+1000*$i] 1 1 1 1 1 1;
# fix [expr 71005+1000*$i] 1 1 1 1 1 1;
# fix [expr 71013+1000*$i] 1 1 1 1 1 1;
# fix [expr 71015+1000*$i] 1 1 1 1 1 1;
# }
# fix 71003  1 1 1 1 1 1;
# fix 71005  1 1 1 1 1 1;
# fix 78003  1 1 1 1 1 1;
# fix 78005  1 1 1 1 1 1;

#柱底
for {set i 1} {$i<=[expr $N_span-1]} {incr i 1} {
node [expr 71006+1000*$i] 	[expr 32.6*$i+32.6]   2.3   [expr -1.859-1.543-0.2-8]
}

# # ---------------------------------------------------------------------------------连接单元
# 连接轨道单元
set Ar 76.7e-4; 
set Er [ expr 2.059e11]; 	set miuRail 0.3; 	set G_rail [expr $Er/(1+$miuRail)/2.0];
set Jr  [ expr 210.4e-8 ];#不确定
set Iry [ expr 3038.3e-8];
set Irz [ expr 512.3e-8 ];
set transfRail 1000000001; 
geomTransf Linear $transfRail     0      0       1;    #vec_xz X x = y
#                                                               $vecxzX $vecxzY $vecxzZ

set mrail [expr 60.21];

for {set i 1} {$i<= $Nnode+$N_per_Node*2-1} {incr i 1} {
	# X，Y，Z 方向的单元编号分别以1，2，3开始
	element elasticBeamColumn [expr 10000 +$i] [expr 10000 +$i] [expr 10001 +$i] $Ar $Er $G_rail $Jr $Iry $Irz $transfRail -mass $mrail;#
	element elasticBeamColumn [expr 50000 +$i] [expr 50000 +$i] [expr 50001 +$i] $Ar $Er $G_rail $Jr $Iry $Irz $transfRail -mass $mrail;#
	# element elasticBeamColumn [expr 110000 +$i] [expr 110000 +$i] [expr 110001 +$i] $Ar $Er $G_rail $Jr $Iry $Irz $transfRail -mass $mrail;#
	# element elasticBeamColumn [expr 510000 +$i] [expr 510000 +$i] [expr 510001 +$i] $Ar $Er $G_rail $Jr $Iry $Irz $transfRail -mass $mrail;#
}
puts "the rail is done"



# ----------轨道-轨枕 连接刚度和阻尼------------
set kSleeperRailx [expr $N_spring*20.0e6];      set kSleeperRailThetax [expr $N_spring*45.0e3];
set kSleeperRaily [expr $N_spring*20.0e6];      set kSleeperRailThetay [expr $N_spring*45.0e3];
set kSleeperRailz [expr $N_spring*500.0e6];     set kSleeperRailThetaz [expr $N_spring*45.0e3];
set cSleeperRailx [expr $N_spring*50.0e3];                             
set cSleeperRaily [expr $N_spring*50.0e3];                             
set cSleeperRailz [expr $N_spring*200.0e3];                            

uniaxialMaterial Elastic 2001  $kSleeperRailx;  uniaxialMaterial Elastic 2004  $kSleeperRailThetax;
uniaxialMaterial Elastic 2002  $kSleeperRaily;   uniaxialMaterial Elastic 2005  $kSleeperRailThetay;
uniaxialMaterial Elastic 2003  $kSleeperRailz;   uniaxialMaterial Elastic 2006  $kSleeperRailThetaz;
uniaxialMaterial Viscous 2011  $cSleeperRailx  1.0;
uniaxialMaterial Viscous 2012  $cSleeperRaily  1.0;
uniaxialMaterial Viscous 2013  $cSleeperRailz  1.0;

for {set i 1} {$i<=$Nnode+$N_per_Node*2} {incr i 1} {#刚度的单元编号为上部的节点编号+100 阻尼+200
	# springs 轨枕-轨道，弹簧单元编号+30=阻尼单元编号，X，Y，Z 方向的单元编号分别以1，2，3开始
	element twoNodeLink    [expr 10100000 +$i]  [expr 10000  +$i] [expr 2100000 +$i] -mat 2003 2001 2002  2004 2005 2006 -dir 1 2 3 4 5 6 -orient 0 0 1   1 0 0;
	element twoNodeLink    [expr 50100000 +$i]  [expr 50000  +$i] [expr 2500000 +$i] -mat 2003 2001 2002  2004 2005 2006 -dir 1 2 3 4 5 6 -orient 0 0 1   1 0 0;
	# element twoNodeLink    [expr 111000 +$i]  [expr 110000 +$i] [expr 2110000 +$i] -mat 2003 2001 2002  2004 2005 2006 -dir 1 2 3 4 5 6 -orient 0 0 1   1 0 0;
	# element twoNodeLink    [expr 511000 +$i]  [expr 510000 +$i] [expr 2510000 +$i] -mat 2003 2001 2002  2004 2005 2006 -dir 1 2 3 4 5 6 -orient 0 0 1   1 0 0;

	# dampings 轨枕-轨道，X，Y，Z 方向的单元编号分别以1，2，3开始
	element twoNodeLink    [expr 10200000 +$i]  [expr 10000  +$i] [expr 2100000 +$i] -mat 2013 2011 2012   -dir 1 2 3  -orient 0 0 1   1 0 0;
	element twoNodeLink    [expr 50200000 +$i]  [expr 50000  +$i] [expr 2500000 +$i] -mat 2013 2011 2012   -dir 1 2 3  -orient 0 0 1   1 0 0;
	# element twoNodeLink    [expr 112000 +$i]  [expr 110000 +$i] [expr 2110000 +$i] -mat 2013 2011 2012   -dir 1 2 3  -orient 0 0 1   1 0 0;
	# element twoNodeLink    [expr 512000 +$i]  [expr 510000 +$i] [expr 2510000 +$i] -mat 2013 2011 2012   -dir 1 2 3  -orient 0 0 1   1 0 0;
}

 puts "the sleeper is done"		

# # ----------轨枕-桥梁上板面 连接刚度和阻尼------------

# set kUpDeckSleeperx [expr $N_spring*30.0e6 /2.0];
# set kUpDeckSleepery [expr $N_spring*7.5e6  /2.0];
# set kUpDeckSleeperz [expr $N_spring*100.0e6/2.0];
# set cUpDeckSleeperx [expr $N_spring*50.0e3 /2.0];
# set cUpDeckSleepery [expr $N_spring*50.0e3 /2.0];
# set cUpDeckSleeperz [expr $N_spring*50.0e3 /2.0];

# uniaxialMaterial Elastic 1001  $kUpDeckSleeperx;
# uniaxialMaterial Elastic 1002  $kUpDeckSleepery;
# uniaxialMaterial Elastic 1003  $kUpDeckSleeperz;
# uniaxialMaterial Viscous 1011  $cUpDeckSleeperx  1.0;
# uniaxialMaterial Viscous 1012  $cUpDeckSleepery  1.0;
# uniaxialMaterial Viscous 1013  $cUpDeckSleeperz  1.0;

# for {set i 1} {$i<=$Nnode} {incr i 1} {
	# # springs 轨枕-桥梁上板面，弹簧单元编号+30=阻尼单元编号，X，Y，Z 方向的单元编号分别以1，2，3开始
	# element twoNodeLink    [expr 2101000 +$i]  [expr 2100000 +$i] [expr 3100000 +$i] -mat 1003 1001 1002 -dir 1 2 3  -orient 0 0 1   1 0 0;
	# element twoNodeLink    [expr 2501000 +$i]  [expr 2500000 +$i] [expr 3500000 +$i] -mat 1003 1001 1002 -dir 1 2 3  -orient 0 0 1   1 0 0;
	# element twoNodeLink    [expr 2111000 +$i]  [expr 2110000 +$i] [expr 3110000 +$i] -mat 1003 1001 1002 -dir 1 2 3  -orient 0 0 1   1 0 0;
	# element twoNodeLink    [expr 2511000 +$i]  [expr 2510000 +$i] [expr 3510000 +$i] -mat 1003 1001 1002 -dir 1 2 3  -orient 0 0 1   1 0 0;
	# # dampings 轨枕-桥梁上板面，X，Y，Z 方向的单元编号分别以1，2，3开始
	# element twoNodeLink    [expr 2102000 +$i]  [expr 2100000 +$i] [expr 3100000 +$i] -mat 1013 1011 1012 -dir 1 2 3  -orient 0 0 1   1 0 0;
	# element twoNodeLink    [expr 2502000 +$i]  [expr 2500000 +$i] [expr 3500000 +$i] -mat 1013 1011 1012 -dir 1 2 3  -orient 0 0 1   1 0 0;
	# element twoNodeLink    [expr 2112000 +$i]  [expr 2110000 +$i] [expr 3110000 +$i] -mat 1013 1011 1012 -dir 1 2 3  -orient 0 0 1   1 0 0;
	# element twoNodeLink    [expr 2512000 +$i]  [expr 2510000 +$i] [expr 3510000 +$i] -mat 1013 1011 1012 -dir 1 2 3  -orient 0 0 1   1 0 0;
# }

# for {set i 1} {$i<=$Nnode+2*$N_per_Node} {incr i 1} {
# #rigidLink beam [expr 10000+$i] [expr 50000+$i] ;
# rigidLink beam [expr 2100000+$i] [expr 2500000+$i] ;
# rigidLink beam [expr 2110000+$i] [expr 2510000+$i] ;
# #rigidLink beam [expr 2500000+$i] [expr 2110000+$i] ;
# }


#轨道板与主梁节点的刚臂  
for {set i 1} {$i<=$Nnode} {incr i 1} {
	# these rigidLink beam commands constrain all the dofs(translational and rotational) of the second node to the first.
	# rigidLink beam a b --- link b to a 
	rigidLink beam [expr 40000 +$i] [expr 2100000 +$i+$N_per_Node] ;
	rigidLink beam [expr 40000 +$i] [expr 2500000 +$i+$N_per_Node] ;
	# rigidLink beam [expr 40000 +$i] [expr 2110000 +$i+$N_per_Node] ;
	# rigidLink beam [expr 40000 +$i] [expr 2510000 +$i+$N_per_Node] ;
}

#主梁单元
set A_girder 8.343 ;set E_girder [expr 44.0E9*$N_E_bridge]; 	set miu_girder 0.2; 	set G_girder [expr $E_girder/(1+$miu_girder)/2.0];
#set Ix_girder [ expr 16.815]; 
set Iy_girder [ expr 9.0   ];  
set Iz_girder [ expr 69.282];
set Ix_girder [ expr $Iy_girder+$Iz_girder];  
set density_girder 2500;
set transfGirderBeamID 2000001; geomTransf Linear $transfGirderBeamID     0      0       1;   #与全局坐标系一致
#主梁编号等于前一个主梁单元编号加100

	
# for {set i 1} {$i<=($N_per_span)} {incr i 1} {
# element elasticBeamColumn [expr 40100+$i+($N_per_span+1)*0] [expr 40000+$i+($N_per_span+1)*0] [expr 40001+$i+($N_per_span+1)*0] $A_girder $E_girder $G_girder $Ix_girder $Iy_girder $Iz_girder $transfGirderBeamID -mass [expr $Lele*$density_girder];#
# element elasticBeamColumn [expr 40100+$i+($N_per_span+1)*1] [expr 40000+$i+($N_per_span+1)*1] [expr 40001+$i+($N_per_span+1)*1] $A_girder $E_girder $G_girder $Ix_girder $Iy_girder $Iz_girder $transfGirderBeamID -mass [expr $Lele*$density_girder];#
# element elasticBeamColumn [expr 40100+$i+($N_per_span+1)*2] [expr 40000+$i+($N_per_span+1)*2] [expr 40001+$i+($N_per_span+1)*2] $A_girder $E_girder $G_girder $Ix_girder $Iy_girder $Iz_girder $transfGirderBeamID -mass [expr $Lele*$density_girder];#
# element elasticBeamColumn [expr 40100+$i+($N_per_span+1)*3] [expr 40000+$i+($N_per_span+1)*3] [expr 40001+$i+($N_per_span+1)*3] $A_girder $E_girder $G_girder $Ix_girder $Iy_girder $Iz_girder $transfGirderBeamID -mass [expr $Lele*$density_girder];#
# element elasticBeamColumn [expr 40100+$i+($N_per_span+1)*4] [expr 40000+$i+($N_per_span+1)*4] [expr 40001+$i+($N_per_span+1)*4] $A_girder $E_girder $G_girder $Ix_girder $Iy_girder $Iz_girder $transfGirderBeamID -mass [expr $Lele*$density_girder];#
# element elasticBeamColumn [expr 40100+$i+($N_per_span+1)*5] [expr 40000+$i+($N_per_span+1)*5] [expr 40001+$i+($N_per_span+1)*5] $A_girder $E_girder $G_girder $Ix_girder $Iy_girder $Iz_girder $transfGirderBeamID -mass [expr $Lele*$density_girder];#
# element elasticBeamColumn [expr 40100+$i+($N_per_span+1)*6] [expr 40000+$i+($N_per_span+1)*6] [expr 40001+$i+($N_per_span+1)*6] $A_girder $E_girder $G_girder $Ix_girder $Iy_girder $Iz_girder $transfGirderBeamID -mass [expr $Lele*$density_girder];#
# }	
#主梁单元
for {set i 1} {$i<=($N_per_span)} {incr i 1} {
for {set j 1} {$j<=($N_span)} {incr j 1} {
element elasticBeamColumn [expr 40100+$i+($N_per_span+1)*($j-1)] [expr 40000+$i+($N_per_span+1)*($j-1)] [expr 40001+$i+($N_per_span+1)*($j-1)] $A_girder $E_girder $G_girder $Ix_girder $Iy_girder $Iz_girder $transfGirderBeamID -mass [expr $A_girder*$density_girder];#
}	
}
puts "the bridge is done"									  
 




#主梁与支座上端的连接
rigidLink beam  40001  71001;rigidLink beam  40001 71002;
# rigidLink beam  [ expr 40000+($N_per_span+1)*1]   72001;rigidLink beam  [ expr 40000+($N_per_span+1)*1]   72002;
# rigidLink beam  [ expr 40000+($N_per_span+1)*1+1] 72011;rigidLink beam  [ expr 40000+($N_per_span+1)*1+1] 72012;
# rigidLink beam  [ expr 40000+($N_per_span+1)*2]   73001;rigidLink beam  [ expr 40000+($N_per_span+1)*2]   73002;
# rigidLink beam  [ expr 40000+($N_per_span+1)*2+1] 73011;rigidLink beam  [ expr 40000+($N_per_span+1)*2+1] 73012;
# rigidLink beam  [ expr 40000+($N_per_span+1)*3]   74001;rigidLink beam  [ expr 40000+($N_per_span+1)*3]   74002;
# rigidLink beam  [ expr 40000+($N_per_span+1)*3+1] 74011;rigidLink beam  [ expr 40000+($N_per_span+1)*3+1] 74012;
# rigidLink beam  [ expr 40000+($N_per_span+1)*4]   75001;rigidLink beam  [ expr 40000+($N_per_span+1)*4]   75002;
# rigidLink beam  [ expr 40000+($N_per_span+1)*4+1] 75011;rigidLink beam  [ expr 40000+($N_per_span+1)*4+1] 75012;
# rigidLink beam  [ expr 40000+($N_per_span+1)*5]   76001;rigidLink beam  [ expr 40000+($N_per_span+1)*5]   76002;
# rigidLink beam  [ expr 40000+($N_per_span+1)*5+1] 76011;rigidLink beam  [ expr 40000+($N_per_span+1)*5+1] 76012;
# rigidLink beam  [ expr 40000+($N_per_span+1)*6]   77001;rigidLink beam  [ expr 40000+($N_per_span+1)*6]   77002;
# rigidLink beam  [ expr 40000+($N_per_span+1)*6+1] 77011;rigidLink beam  [ expr 40000+($N_per_span+1)*6+1] 77012;
# rigidLink beam  [ expr 40000+$Nnode]              78001;rigidLink beam  [ expr 40000+$Nnode]              78002;

for {set j 1} {$j<=($N_span-1)} {incr j 1} {
rigidLink beam  [ expr 40000+($N_per_span+1)*$j]     [expr 71001+1000*$j];rigidLink beam  [ expr 40000+($N_per_span+1)*$j]   [expr 71002+1000*$j ];
rigidLink beam  [ expr 40000+($N_per_span+1)*$j+1]   [expr 71011+1000*$j];rigidLink beam  [ expr 40000+($N_per_span+1)*$j+1] [expr 71012+1000*$j ];
}
rigidLink beam  [ expr 40000+$Nnode]              [expr 71001+1000*$N_span] ;rigidLink beam  [ expr 40000+$Nnode]             [expr 71002+1000*$N_span ];
#支座弹簧的连接
set kBearingx [expr 30.0e6 *$Lele/2.0*$N_spring_bridge];       set kBearingThetax [expr $N_spring_bridge*45.0e3]; #*$Lele/2.0
set kBearingy [expr 7.5e6  *$Lele/2.0*$N_spring_bridge];        set kBearingThetay [expr $N_spring_bridge*45.0e3];
set kBearingz [expr 100.0e6*$Lele/2.0*$N_spring_bridge];      set kBearingThetaz [expr $N_spring_bridge*45.0e3];
set cBearingx [expr 50.0e3 *$Lele/2.0*$N_spring_bridge];
set cBearingy [expr 50.0e3 *$Lele/2.0*$N_spring_bridge];
set cBearingz [expr 50.0e3 *$Lele/2.0*$N_spring_bridge];

uniaxialMaterial Elastic 3001  $kBearingx;          uniaxialMaterial Elastic 3004  $kBearingThetax;
uniaxialMaterial Elastic 3002  $kBearingy;          uniaxialMaterial Elastic 3005  $kBearingThetay;
uniaxialMaterial Elastic 3003  $kBearingz;          uniaxialMaterial Elastic 3006  $kBearingThetaz;
uniaxialMaterial Viscous 3011  $cBearingx  1.0;
uniaxialMaterial Viscous 3012  $cBearingy  1.0;
uniaxialMaterial Viscous 3013  $cBearingz  1.0;

#弹簧单元编号为上部单元节点编号+100
for {set i 1} {$i<=$N_span+1} {incr i 1} {
# element twoNodeLink    [expr 70101+$i*1000 ] [expr 70001+$i*1000] [expr 70003+$i*1000] -mat 3003 3001 3002 3004 3005 3006  -dir 1 2 3 4 5 6  -orient 0 0 1   1 0 0;
# element twoNodeLink    [expr 70102+$i*1000 ] [expr 70002+$i*1000] [expr 70005+$i*1000] -mat 3003 3001 3002 3004 3005 3006  -dir 1 2 3 4 5 6  -orient 0 0 1   1 0 0;

element twoNodeLink    [expr 70101+$i*1000 ] [expr 70001+$i*1000] [expr 70003+$i*1000] -mat 3003 3001 3002                 -dir 1 2 3        -orient 0 0 1   1 0 0;
element twoNodeLink    [expr 70102+$i*1000 ] [expr 70002+$i*1000] [expr 70005+$i*1000] -mat 3003 3001 3002                 -dir 1 2 3        -orient 0 0 1   1 0 0;

}

for {set i 1} {$i<=$N_span-1} {incr i 1} {
# element twoNodeLink    [expr 71111+$i*1000 ] [expr 71011+$i*1000] [expr 71013+$i*1000] -mat 3003 3001 3002 3004 3005 3006  -dir 1 2 3 4 5 6 -orient 0 0 1   1 0 0;
# element twoNodeLink    [expr 71112+$i*1000 ] [expr 71012+$i*1000] [expr 71015+$i*1000] -mat 3003 3001 3002 3004 3005 3006  -dir 1 2 3 4 5 6 -orient 0 0 1   1 0 0;

element twoNodeLink    [expr 71111+$i*1000 ] [expr 71011+$i*1000] [expr 71013+$i*1000] -mat 3003 3001 3002                 -dir 1 2 3        -orient 0 0 1   1 0 0;
element twoNodeLink    [expr 71112+$i*1000 ] [expr 71012+$i*1000] [expr 71015+$i*1000] -mat 3003 3001 3002                 -dir 1 2 3        -orient 0 0 1   1 0 0;

}

#桥墩顶部刚臂
for {set i 1} {$i<=$N_span-1} {incr i 1} {
rigidLink beam [expr 71004+$i*1000] [expr 71005+$i*1000];
rigidLink beam [expr 71004+$i*1000] [expr 71003+$i*1000];
rigidLink beam [expr 71004+$i*1000] [expr 71013+$i*1000];
rigidLink beam [expr 71004+$i*1000] [expr 71015+$i*1000];
}



#桥墩单元
set E_Column2 [ expr 34.5E9]; set miu_Column2 0.2; set G_Column2 [expr $E_Column2/(1+$miu_Column2)/2.0];
set density_Column2 2500;
set transf_ID_Column2 3000001; geomTransf Linear $transf_ID_Column2 -1 0 0;#vec_xz X x = 
for {set i 1} {$i<=$N_span-1} {incr i 1} {
element elasticBeamColumn  [expr 71104+$i*1000] [expr 71004+$i*1000] [expr 71006+$i*1000]  15.86 	$E_Column2 $G_Column2 97.85 	29.24 	68.61 	$transf_ID_Column2 -mass [expr $density_Column2*8];
}

fix 71003 1 1 1  1 1 1;
fix 71005 1 1 1  1 1 1;
fix [expr 71003+1000*$N_span] 1 1 1  1 1 1;
fix [expr 71005+1000*$N_span] 1 1 1  1 1 1;

for {set i 1} {$i<=$N_span-1} {incr i 1} {
fix [expr 71006+1000*$i] 1 1 1  1 1 1; 

}
# fix 72006 1 1 1  1 1 1; 
# fix 73006 1 1 1  1 1 1; 
# fix 74006 1 1 1  1 1 1; 
# fix 75006 1 1 1  1 1 1; 
# fix 76006 1 1 1  1 1 1; 
# fix 77006 1 1 1  1 1 1; 
puts "the model is done"

# # 桥梁自重
# # gravity pattern of the bridge 桥的自重
# pattern Plain 3002020 { Series -time  		{ 0.0   0.02   10000.0 }
								# -values 	{ 0.0   1.0   	1.0 } }  {
	# #-------gravity of rail above the bridge
	# set g 9.801;
	# for {set i 1} {$i<= $N_per_span} {incr i 1} {
		# # eleLoad -ele $eleTag1 <$eleTag2 ....> -type -beamUniform $Wy $Wz <$Wx>
		# eleLoad -ele  [expr 40100+$i] 	                  -type -beamUniform  0.0  [expr -$density_girder*$g*$Lele*$A_girder];#
		# eleLoad -ele  [expr 40100+$i+($N_per_span+1)]     -type -beamUniform  0.0  [expr -$density_girder*$g*$Lele*$A_girder];#
		# eleLoad -ele  [expr 40100+$i+($N_per_span+1)*2]   -type -beamUniform  0.0  [expr -$density_girder*$g*$Lele*$A_girder];#
		# eleLoad -ele  [expr 40100+$i+($N_per_span+1)*3]   -type -beamUniform  0.0  [expr -$density_girder*$g*$Lele*$A_girder];#
	    # eleLoad -ele  [expr 40100+$i+($N_per_span+1)*4]   -type -beamUniform  0.0  [expr -$density_girder*$g*$Lele*$A_girder];#
	    # eleLoad -ele  [expr 40100+$i+($N_per_span+1)*5]   -type -beamUniform  0.0  [expr -$density_girder*$g*$Lele*$A_girder];#
	    # eleLoad -ele  [expr 40100+$i+($N_per_span+1)*6]   -type -beamUniform  0.0  [expr -$density_girder*$g*$Lele*$A_girder];#
	
	# }
# }

# # 桥上的风荷载
# pattern Plain 3002021 { Series 	-time  		{ 0.0   0.02  	10000.0 }
								# -values 	{ 0.0   1.0   	1.0 } }  {
	
	
# load [expr 40000+1*3] 0.0 28.4652825529653803 0.0 0.0 0.0 0.0
# load [expr 40000+2*3] 0.0 33.8760387407191104 0.0 0.0 0.0 0.0
# load [expr 40000+3*3] 0.0 39.7572954665384231 0.0 0.0 0.0 0.0
# load [expr 40000+4*3] 0.0 46.1090527304232438 0.0 0.0 0.0 0.0
# load [expr 40000+5*3] 0.0 52.9313105323736224 0.0 0.0 0.0 0.0
# load [expr 40000+6*3] 0.0 58.4145961991006857 0.0 0.0 0.0 0.0
# load [expr 40000+7*3] 0.0 58.4193636520144537 0.0 0.0 0.0 0.0
# load [expr 40000+8*3] 0.0 58.4255085137515451 0.0 0.0 0.0 0.0
# load [expr 40000+9*3] 0.0 58.4334284076253709 0.0 0.0 0.0 0.0
# load [expr 40000+10*3] 0.0 58.4436370657220507 0.0 0.0 0.0 0.0
# load [expr 40000+11*3] 0.0 58.4567955668165098 0.0 0.0 0.0 0.0
# load [expr 40000+12*3] 0.0 58.4737562128507662 0.0 0.0 0.0 0.0
# load [expr 40000+13*3] 0.0 58.4956208356679426 0.0 0.0 0.0 0.0
# load [expr 40000+14*3] 0.0 58.5238058427651282 0.0 0.0 0.0 0.0
# load [expr 40000+15*3] 0.0 58.5601412233373466 0.0 0.0 0.0 0.0
# load [expr 40000+16*3] 0.0 58.6069902321057086 0.0 0.0 0.0 0.0
# load [expr 40000+17*3] 0.0 58.6673963986576084 0.0 0.0 0.0 0.0
# load [expr 40000+18*3] 0.0 58.7452970233199636 0.0 0.0 0.0 0.0
# load [expr 40000+19*3] 0.0 58.8457761839670113 0.0 0.0 0.0 0.0
# load [expr 40000+20*3] 0.0 58.9753990383468931 0.0 0.0 0.0 0.0
# load [expr 40000+21*3] 0.0 59.1426789001740758 0.0 0.0 0.0 0.0
# load [expr 40000+22*3] 0.0 59.3586229875371885 0.0 0.0 0.0 0.0
# load [expr 40000+23*3] 0.0 59.6375085872890196 0.0 0.0 0.0 0.0
# load [expr 40000+24*3] 0.0 59.9979352557165413 0.0 0.0 0.0 0.0
# load [expr 40000+25*3] 0.0 60.4640522555622937 0.0 0.0 0.0 0.0
# load [expr 40000+26*3] 0.0 61.0674528248225315 0.0 0.0 0.0 0.0
# load [expr 40000+27*3] 0.0 61.8495900288900344 0.0 0.0 0.0 0.0
# load [expr 40000+28*3] 0.0 62.8649410507133197 0.0 0.0 0.0 0.0
# load [expr 40000+29*3] 0.0 64.1857734135947311 0.0 0.0 0.0 0.0
# load [expr 40000+30*3] 0.0 65.9083947853792296 0.0 0.0 0.0 0.0
# load [expr 40000+31*3] 0.0 68.1621298314168342 0.0 0.0 0.0 0.0
# load [expr 40000+32*3] 0.0 71.1228321294270955 0.0 0.0 0.0 0.0
# load [expr 40000+33*3] 0.0 75.0314977362331348 0.0 0.0 0.0 0.0
# load [expr 40000+34*3] 0.0 80.2231198706285937 0.0 0.0 0.0 0.0
# load [expr 40000+35*3] 0.0 87.1708897830034033 0.0 0.0 0.0 0.0
# load [expr 40000+36*3] 0.0 96.5506274222231298 0.0 0.0 0.0 0.0
# load [expr 40000+37*3] 0.0 109.3461796208393224 0.0 0.0 0.0 0.0
# load [expr 40000+38*3] 0.0 127.0123490801154418 0.0 0.0 0.0 0.0
# load [expr 40000+39*3] 0.0 151.7305347501600181 0.0 0.0 0.0 0.0
# load [expr 40000+40*3] 0.0 151.7305347501600750 0.0 0.0 0.0 0.0
# load [expr 40000+41*3] 0.0 127.0123490801154844 0.0 0.0 0.0 0.0
# load [expr 40000+42*3] 0.0 109.3461796208393935 0.0 0.0 0.0 0.0
# load [expr 40000+43*3] 0.0 96.5506274222230445 0.0 0.0 0.0 0.0
# load [expr 40000+44*3] 0.0 87.1708897830033465 0.0 0.0 0.0 0.0
# load [expr 40000+45*3] 0.0 80.2231198706286506 0.0 0.0 0.0 0.0
# load [expr 40000+46*3] 0.0 75.0314977362331490 0.0 0.0 0.0 0.0
# load [expr 40000+47*3] 0.0 71.1228321294270955 0.0 0.0 0.0 0.0
# load [expr 40000+48*3] 0.0 68.1621298314168058 0.0 0.0 0.0 0.0
# load [expr 40000+49*3] 0.0 65.9083947853792296 0.0 0.0 0.0 0.0
# load [expr 40000+50*3] 0.0 64.1857734135947453 0.0 0.0 0.0 0.0
# load [expr 40000+51*3] 0.0 62.8649410507133197 0.0 0.0 0.0 0.0
# load [expr 40000+52*3] 0.0 61.8495900288900344 0.0 0.0 0.0 0.0
# load [expr 40000+53*3] 0.0 61.0674528248225315 0.0 0.0 0.0 0.0
# load [expr 40000+54*3] 0.0 60.4640522555622937 0.0 0.0 0.0 0.0
# load [expr 40000+55*3] 0.0 59.9979352557165413 0.0 0.0 0.0 0.0
# load [expr 40000+56*3] 0.0 59.6375085872890196 0.0 0.0 0.0 0.0
# load [expr 40000+57*3] 0.0 59.3586229875371885 0.0 0.0 0.0 0.0
# load [expr 40000+58*3] 0.0 59.1426789001740758 0.0 0.0 0.0 0.0
# load [expr 40000+59*3] 0.0 58.9753990383468931 0.0 0.0 0.0 0.0
# load [expr 40000+60*3] 0.0 58.8457761839670113 0.0 0.0 0.0 0.0
# load [expr 40000+61*3] 0.0 58.7452970233199636 0.0 0.0 0.0 0.0
# load [expr 40000+62*3] 0.0 58.6673963986576084 0.0 0.0 0.0 0.0
# load [expr 40000+63*3] 0.0 58.6069902321057086 0.0 0.0 0.0 0.0
# load [expr 40000+64*3] 0.0 58.5601412233373466 0.0 0.0 0.0 0.0
# load [expr 40000+65*3] 0.0 58.5238058427651282 0.0 0.0 0.0 0.0
# load [expr 40000+66*3] 0.0 58.4956208356679426 0.0 0.0 0.0 0.0
# load [expr 40000+67*3] 0.0 58.4737562128507662 0.0 0.0 0.0 0.0
# load [expr 40000+68*3] 0.0 58.4567955668165098 0.0 0.0 0.0 0.0
# load [expr 40000+69*3] 0.0 58.4436370657220507 0.0 0.0 0.0 0.0
# load [expr 40000+70*3] 0.0 58.4334284076253709 0.0 0.0 0.0 0.0
# load [expr 40000+71*3] 0.0 58.4255085137515451 0.0 0.0 0.0 0.0
# load [expr 40000+72*3] 0.0 58.4193636520144537 0.0 0.0 0.0 0.0
# # load [expr 40000+73*3] 0.0 58.4145961991006857 0.0 0.0 0.0 0.0
# # load [expr 40000+74*3] 0.0 52.9313105323737574 0.0 0.0 0.0 0.0
# # load [expr 40000+75*3] 0.0 46.1090527304234286 0.0 0.0 0.0 0.0
# # load [expr 40000+76*3] 0.0 39.7572954665385723 0.0 0.0 0.0 0.0
# # load [expr 40000+77*3] 0.0 33.8760387407191601 0.0 0.0 0.0 0.0

# }





