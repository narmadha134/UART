# ####################################################################

#  Created by Genus(TM) Synthesis Solution 21.14-s082_1 on Mon Feb 09 15:52:49 IST 2026

# ####################################################################

set sdc_version 2.0

set_units -capacitance 1000fF
set_units -time 1000ps

# Set the current design
current_design uart_tx

create_clock -name "clk" -period 2.0 -waveform {0.0 1.0} [get_ports clk]
set_clock_transition 0.1 [get_clocks clk]
set_load -pin_load 0.15 [get_ports rs232_tx]
set_load -pin_load 0.15 [get_ports done]
set_clock_gating_check -setup 0.0 
set_max_fanout 20.000 [current_design]
set_input_transition 0.12 [get_ports clk]
set_input_transition 0.12 [get_ports rst_n]
set_input_transition 0.12 [get_ports start]
set_input_transition 0.12 [get_ports {data[7]}]
set_input_transition 0.12 [get_ports {data[6]}]
set_input_transition 0.12 [get_ports {data[5]}]
set_input_transition 0.12 [get_ports {data[4]}]
set_input_transition 0.12 [get_ports {data[3]}]
set_input_transition 0.12 [get_ports {data[2]}]
set_input_transition 0.12 [get_ports {data[1]}]
set_input_transition 0.12 [get_ports {data[0]}]
set_wire_load_mode "enclosed"
set_clock_uncertainty -setup 0.01 [get_ports clk]
set_clock_uncertainty -hold 0.01 [get_ports clk]
