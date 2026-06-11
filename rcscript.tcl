# RTL Script to run Basic Synthesis Flow
set_db init_lib_search_path /home/install/FOUNDRY/digital/90nm/dig/lib   
set_db hdl_search_path /home/student/23ECR166
set_db library slow.lib
read_hdl uart.v
elaborate 
read_sdc /home/student/23ECR166/constraints_sdc.sdc

set_db syn_generic_effort medium
syn_generic
set_db syn_map_effort medium
syn_map
set_db syn_opt_effort medium
syn_opt


write_hdl > uart_netlist.v
write_sdc > uart_block.sdc
report_area > uart_area.rep
report_gates > uart_gate.rep
report_power > uart_power.rep
report_timing > uart_timing.rep
gui_show


