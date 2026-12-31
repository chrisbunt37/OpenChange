G21 G90 G94
#<ATC_z> = -95.000
#<Tool_1_x> = 3.800
#<Tool_1_y> = 477.200
#<Tool_2_x> = 47.800
#<Tool_2_y> = 477.200
#<Tool_3_x> = 91.800
#<Tool_3_y> = 477.200
#<Tool_4_x> = 135.800
#<Tool_4_y> = 477.200
#<Tool_5_x> = 179.800
#<Tool_5_y> = 477.200
#<Tool_6_x> = 223.800
#<Tool_6_y> = 477.200
#<Probe_x> = 0
#<Probe_y> = 0
#<Probe_min_z> = -110
#<Setter_ref_z> = -80
#<Probe_fast> = 300
#<Probe_slow> = 40
#<Spindle_stop_time> = 4
#<Unload_Impacts> = 3
#<Load_Tool?> = 1
#<Unload_Tool?> = 1
o100 if [#<_current_tool> EQ 1]
#<Unload_x> = #<Tool_1_x>
#<Unload_y> = #<Tool_1_y>
o100 elseif [#<_current_tool> EQ 2]
#<Unload_x> = #<Tool_2_x>
#<Unload_y> = #<Tool_2_y>
o100 elseif [#<_current_tool> EQ 3]
#<Unload_x> = #<Tool_3_x>
#<Unload_y> = #<Tool_3_y>
o100 elseif [#<_current_tool> EQ 4]
#<Unload_x> = #<Tool_4_x>
#<Unload_y> = #<Tool_4_y>
o100 elseif [#<_current_tool> EQ 5]
#<Unload_x> = #<Tool_5_x>
#<Unload_y> = #<Tool_5_y>
o100 elseif [#<_current_tool> EQ 6]
#<Unload_x> = #<Tool_6_x>
#<Unload_y> = #<Tool_6_y>
o100 else
#<Unload_Tool?> = 0
(MSG, No Tool Loaded: Loading Selected Tool)
o100 endif
o101 if [#<_selected_tool> EQ 1]
#<Load_x> = #<Tool_1_x>
#<Load_y> = #<Tool_1_y>
o101 elseif [#<_selected_tool> EQ 2]
#<Load_x> = #<Tool_2_x>
#<Load_y> = #<Tool_2_y>
o101 elseif [#<_selected_tool> EQ 3]
#<Load_x> = #<Tool_3_x>
#<Load_y> = #<Tool_3_y>
o101 elseif [#<_selected_tool> EQ 4]
#<Load_x> = #<Tool_4_x>
#<Load_y> = #<Tool_4_y>
o101 elseif [#<_selected_tool> EQ 5]
#<Load_x> = #<Tool_5_x>
#<Load_y> = #<Tool_5_y>
o101 elseif [#<_selected_tool> EQ 6]
#<Load_x> = #<Tool_6_x>
#<Load_y> = #<Tool_6_y>
o101 else
#<Load_Tool?> = 0
(MSG, No Tool Selected: Unloading Current Tool)
o101 endif
M5
G53 G0 Z0
o102 if [#<Unload_Tool?> EQ 1]
G53 G0 X[#<Unload_x>] Y[#<Unload_y>]
G53 G0 Z[#<ATC_z>]
M5
G53 G0 Z[#<ATC_z>]
G91
M4 S1400
G4 P2
G0 Z-22
G0 Z12
G0 Z-8
G4 P0.5
M5
G4 P0.5
G90
G53 G0 Z0
o102 endif
o104 if [#<Load_Tool?> EQ 1]
G53 G0 X[#<Load_x>] Y[#<Load_y>]
G53 G0 Z[#<ATC_z>]
M5
G53 G0 Z[#<ATC_z>]
G91
G1 Z-20 F1000
M3 S2100
G4 P0.5
G1 Z-2 F500
G0 Z10
o105 repeat [#<Unload_Impacts>]
G4 P0.75
G0 Z-12
G4 P0.25
G0 Z12
o105 endrepeat
M5
G90
G53 G0 Z0
o104 endif
M61 Q#<_selected_tool>
G49
o106 if [#<Load_Tool?> EQ 1]
M5
G4 P[#<Spindle_stop_time>]
G53 G0 Z0
G53 G0 X[#<Probe_x>] Y[#<Probe_y>]
G91
G38.2 Z[#<Probe_min_z>] F[#<Probe_fast>]
G0 Z2
G4 P0.2
G38.2 Z-4 F[#<Probe_slow>]
G90
G43.1 Z[#5063 - #<Setter_ref_z>]
G53 G0 Z0
(MSG, Tool length set)
o106 endif
