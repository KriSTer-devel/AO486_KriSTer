# Portable KV260 KriSTer build script
# Set KRISTER_TEMPLATE_DIR (Template_KriSTer checkout) and UPSTREAM_CORE_DIR (upstream MiSTer repo)
set script_dir [file dirname [file normalize [info script]]]
set repo_root  [file normalize [file join $script_dir ..]]
set krister_template_dir [expr {[info exists ::env(KRISTER_TEMPLATE_DIR)] ? $::env(KRISTER_TEMPLATE_DIR) : [file normalize [file join $repo_root .. Template_KriSTer]]}]
set upstream_core_dir    [expr {[info exists ::env(UPSTREAM_CORE_DIR)] ? $::env(UPSTREAM_CORE_DIR) : [file normalize [file join $repo_root upstream]]}]

# Auto-generated Vivado 2024.1 KV260 Bitstream Build for MiSTer core: ao486
set proj_name "mister_ao486_kv260"
set build_dir "$repo_root/vivado"
set part_name "xck26-sfvc784-2LV-c"
file mkdir $build_dir
create_project -force $proj_name $build_dir -part $part_name
catch { set_property board_part xilinx.com:kv260_som:part0:1.4 [current_project] }
set_param general.maxThreads 4
set rtl_files [list \
  "$krister_template_dir/rtl/kv260_clk_rst.sv" \
  "$krister_template_dir/rtl/kv260_hps_io.sv" \
  "$krister_template_dir/rtl/kv260_ddram_axi.sv" \
  "$krister_template_dir/rtl/kv260_sdram_bridge.sv" \
  "$krister_template_dir/rtl/kv260_ascal.sv" \
  "$krister_template_dir/rtl/kv260_gamma_lut.sv" \
  "$krister_template_dir/rtl/kv260_crt_filter.sv" \
  "$krister_template_dir/rtl/kv260_osd_overlay.sv" \
  "$krister_template_dir/rtl/kv260_audio_lpf.sv" \
  "$krister_template_dir/rtl/kv260_sys/altera_mf_components.vhd" \
  "$krister_template_dir/rtl/kv260_sys/mister_compat_shims.sv" \
  "$krister_template_dir/rtl/kv260_sys/kv260_mister_bridge.sv" \
  "$repo_root/rtl/pll.sv" \
  "$repo_root/rtl/emu_patched.sv" \
  "$repo_root/rtl/kv260_core_emu_adapter.sv" \
  "$krister_template_dir/rtl/kv260_sys/kv260_mister_sys_top.sv" \
  "$krister_template_dir/rtl/kv260_sys/kv260_template_bd_top.sv" \
  "$krister_template_dir/rtl/kv260_sys/kv260_template_bd_wrapper.v" \
  "$upstream_core_dir/rtl/ao486/autogen/decode_commands.v" \
  "$upstream_core_dir/rtl/ao486/autogen/execute_commands.v" \
  "$upstream_core_dir/rtl/ao486/autogen/microcode_commands.v" \
  "$upstream_core_dir/rtl/ao486/autogen/read_commands.v" \
  "$upstream_core_dir/rtl/ao486/autogen/write_commands.v" \
  "$upstream_core_dir/rtl/ao486/autogen/memory_write.v" \
  "$upstream_core_dir/rtl/ao486/autogen/prefetch_control.v" \
  "$upstream_core_dir/rtl/ao486/autogen/exception.v" \
  "$upstream_core_dir/rtl/ao486/startup_default.v" \
  "$upstream_core_dir/rtl/ao486/autogen/defines.v" \
  "$upstream_core_dir/rtl/ao486/pipeline/condition.v" \
  "$upstream_core_dir/rtl/ao486/pipeline/decode.v" \
  "$upstream_core_dir/rtl/ao486/pipeline/decode_commands.v" \
  "$upstream_core_dir/rtl/ao486/pipeline/decode_prefix.v" \
  "$upstream_core_dir/rtl/ao486/pipeline/decode_ready.v" \
  "$upstream_core_dir/rtl/ao486/pipeline/decode_regs.v" \
  "$upstream_core_dir/rtl/ao486/pipeline/execute.v" \
  "$upstream_core_dir/rtl/ao486/pipeline/execute_commands.v" \
  "$upstream_core_dir/rtl/ao486/pipeline/execute_divide.v" \
  "$upstream_core_dir/rtl/ao486/pipeline/execute_multiply.v" \
  "$upstream_core_dir/rtl/ao486/pipeline/execute_offset.v" \
  "$repo_root/rtl/p11_execute_shift.v" \
  "$upstream_core_dir/rtl/ao486/pipeline/fetch.v" \
  "$upstream_core_dir/rtl/ao486/pipeline/microcode.v" \
  "$upstream_core_dir/rtl/ao486/pipeline/microcode_commands.v" \
  "$upstream_core_dir/rtl/ao486/pipeline/pipeline.v" \
  "$upstream_core_dir/rtl/ao486/pipeline/read.v" \
  "$upstream_core_dir/rtl/ao486/pipeline/read_commands.v" \
  "$upstream_core_dir/rtl/ao486/pipeline/read_debug.v" \
  "$upstream_core_dir/rtl/ao486/pipeline/read_effective_address.v" \
  "$upstream_core_dir/rtl/ao486/pipeline/read_mutex.v" \
  "$upstream_core_dir/rtl/ao486/pipeline/read_segment.v" \
  "$upstream_core_dir/rtl/ao486/pipeline/write.v" \
  "$upstream_core_dir/rtl/ao486/pipeline/write_commands.v" \
  "$upstream_core_dir/rtl/ao486/pipeline/write_debug.v" \
  "$upstream_core_dir/rtl/ao486/pipeline/write_register.v" \
  "$upstream_core_dir/rtl/ao486/pipeline/write_stack.v" \
  "$upstream_core_dir/rtl/ao486/pipeline/write_string.v" \
  "$repo_root/rtl/p28_avalon_mem.v" \
  "$repo_root/rtl/p29_icache.v" \
  "$upstream_core_dir/rtl/ao486/memory/link_dcacheread.v" \
  "$upstream_core_dir/rtl/ao486/memory/link_dcachewrite.v" \
  "$upstream_core_dir/rtl/ao486/memory/memory.v" \
  "$repo_root/rtl/p33_memory_read.v" \
  "$repo_root/rtl/p34_memory_write.v" \
  "$upstream_core_dir/rtl/ao486/memory/prefetch.v" \
  "$repo_root/rtl/p36_prefetch_control.v" \
  "$upstream_core_dir/rtl/ao486/memory/prefetch_fifo.v" \
  "$repo_root/rtl/p38_tlb.v" \
  "$upstream_core_dir/rtl/ao486/memory/tlb_memtype.v" \
  "$repo_root/rtl/p40_tlb_regs.v" \
  "$upstream_core_dir/rtl/ao486/exception.v" \
  "$upstream_core_dir/rtl/ao486/global_regs.v" \
  "$upstream_core_dir/rtl/ao486/defines.v" \
  "$upstream_core_dir/rtl/ao486/ao486.v" \
  "$repo_root/rtl/p45_l1_icache.v" \
  "$repo_root/rtl/p46_l2_cache.v" \
  "$upstream_core_dir/rtl/soc/uart/gh_baud_rate_gen.vhd" \
  "$upstream_core_dir/rtl/soc/uart/gh_binary2gray.vhd" \
  "$upstream_core_dir/rtl/soc/uart/gh_counter_down_ce_ld.vhd" \
  "$upstream_core_dir/rtl/soc/uart/gh_counter_down_ce_ld_tc.vhd" \
  "$upstream_core_dir/rtl/soc/uart/gh_counter_integer_down.vhd" \
  "$upstream_core_dir/rtl/soc/uart/gh_DECODE_3to8.vhd" \
  "$upstream_core_dir/rtl/soc/uart/gh_edge_det.vhd" \
  "$upstream_core_dir/rtl/soc/uart/gh_edge_det_XCD.vhd" \
  "$upstream_core_dir/rtl/soc/uart/gh_fifo_async16_rcsr_wf.vhd" \
  "$repo_root/rtl/p56_gh_fifo_async_sr.vhd" \
  "$upstream_core_dir/rtl/soc/uart/gh_gray2binary.vhd" \
  "$upstream_core_dir/rtl/soc/uart/gh_jkff.vhd" \
  "$upstream_core_dir/rtl/soc/uart/gh_parity_gen_Serial.vhd" \
  "$upstream_core_dir/rtl/soc/uart/gh_register_ce.vhd" \
  "$upstream_core_dir/rtl/soc/uart/gh_shift_reg_PL_sl.vhd" \
  "$upstream_core_dir/rtl/soc/uart/gh_shift_reg_se_sl.vhd" \
  "$upstream_core_dir/rtl/soc/uart/gh_uart_Rx_8bit.vhd" \
  "$upstream_core_dir/rtl/soc/uart/gh_uart_Tx_8bit.vhd" \
  "$upstream_core_dir/rtl/soc/uart/gh_uart_16550.vhd" \
  "$repo_root/rtl/p66_uart.v" \
  "$upstream_core_dir/rtl/soc/sound/opl3/opl3_pkg.sv" \
  "$repo_root/rtl/p68_afifo.v" \
  "$repo_root/rtl/p69_calc_phase_inc.sv" \
  "$repo_root/rtl/p70_calc_rhythm_phase.sv" \
  "$repo_root/rtl/p71_dac_prep.sv" \
  "$repo_root/rtl/p72_channels.sv" \
  "$repo_root/rtl/p73_clk_div.sv" \
  "$repo_root/rtl/p74_control_operators.sv" \
  "$repo_root/rtl/p75_edge_detector.sv" \
  "$repo_root/rtl/p76_calc_envelope_shift.sv" \
  "$repo_root/rtl/p77_envelope_generator.sv" \
  "$repo_root/rtl/p78_host_if.sv" \
  "$repo_root/rtl/p79_ksl_add_rom.sv" \
  "$repo_root/rtl/p80_leds.sv" \
  "$repo_root/rtl/p81_mem_multi_bank_reset.sv" \
  "$repo_root/rtl/p82_mem_multi_bank.sv" \
  "$repo_root/rtl/p83_mem_simple_dual_port_async_read.sv" \
  "$repo_root/rtl/p84_mem_simple_dual_port.sv" \
  "$repo_root/rtl/p85_operator.sv" \
  "$repo_root/rtl/p86_opl3_exp_lut.sv" \
  "$repo_root/rtl/p87_opl3_log_sine_lut.sv" \
  "$repo_root/rtl/p88_opl3.sv" \
  "$repo_root/rtl/p89_phase_generator.sv" \
  "$repo_root/rtl/p90_pipeline_sr.sv" \
  "$repo_root/rtl/p91_reset_sync.sv" \
  "$repo_root/rtl/p92_timer.sv" \
  "$repo_root/rtl/p93_timers.sv" \
  "$repo_root/rtl/p94_tremolo.sv" \
  "$repo_root/rtl/p95_trick_sw_detection.sv" \
  "$repo_root/rtl/p96_vibrato.sv" \
  "$repo_root/rtl/p97_sound.v" \
  "$repo_root/rtl/p98_sound_dsp.v" \
  "$repo_root/rtl/p99_saa1099.sv" \
  "$upstream_core_dir/rtl/soc/gus/gus.v" \
  "$repo_root/rtl/p101_gf1.v" \
  "$repo_root/rtl/p102_sdram.sv" \
  "$repo_root/rtl/p103_bram.vhd" \
  "$repo_root/rtl/p104_cdc_vector_handshake_continuous.sv" \
  "$upstream_core_dir/rtl/common/simple_fifo.v" \
  "$repo_root/rtl/p106_simple_fifo_mlab.v" \
  "$upstream_core_dir/rtl/common/simple_mult.v" \
  "$upstream_core_dir/rtl/common/simple_ram.v" \
  "$upstream_core_dir/rtl/common/simple_rom.v" \
  "$upstream_core_dir/rtl/common/simple_single_rom.v" \
  "$repo_root/rtl/p111_synchronizer.sv" \
  "$repo_root/rtl/p112_iobus.v" \
  "$repo_root/rtl/p113_floppy.v" \
  "$repo_root/rtl/p114_ide.v" \
  "$repo_root/rtl/p115_cdda.v" \
  "$repo_root/rtl/p116_joystick.v" \
  "$repo_root/rtl/p117_dma.v" \
  "$repo_root/rtl/p118_pic.v" \
  "$repo_root/rtl/p119_pit.v" \
  "$repo_root/rtl/p120_pit_counter.v" \
  "$repo_root/rtl/p121_ps2.v" \
  "$repo_root/rtl/p122_rtc.v" \
  "$repo_root/rtl/p123_vga.v" \
  "$repo_root/rtl/p124_system.v" \
  "$repo_root/rtl/p125_hps_ext.v" \
  "$repo_root/rtl/p126_math.sv" \
]
add_files -norecurse $rtl_files
catch { set_property file_type {Verilog Header} [get_files -quiet "$upstream_core_dir/rtl/ao486/autogen/decode_commands.v"] }
catch { set_property file_type {Verilog Header} [get_files -quiet "$upstream_core_dir/rtl/ao486/autogen/execute_commands.v"] }
catch { set_property file_type {Verilog Header} [get_files -quiet "$upstream_core_dir/rtl/ao486/autogen/microcode_commands.v"] }
catch { set_property file_type {Verilog Header} [get_files -quiet "$upstream_core_dir/rtl/ao486/autogen/read_commands.v"] }
catch { set_property file_type {Verilog Header} [get_files -quiet "$upstream_core_dir/rtl/ao486/autogen/write_commands.v"] }
catch { set_property file_type {Verilog Header} [get_files -quiet "$upstream_core_dir/rtl/ao486/autogen/memory_write.v"] }
catch { set_property file_type {Verilog Header} [get_files -quiet "$upstream_core_dir/rtl/ao486/autogen/prefetch_control.v"] }
catch { set_property file_type {Verilog Header} [get_files -quiet "$upstream_core_dir/rtl/ao486/autogen/exception.v"] }
catch { set_property file_type {Verilog Header} [get_files -quiet "$upstream_core_dir/rtl/ao486/startup_default.v"] }
catch { set_property file_type {Verilog Header} [get_files -quiet "$upstream_core_dir/rtl/ao486/autogen/defines.v"] }
catch { set_property file_type {Verilog Header} [get_files -quiet "$upstream_core_dir/rtl/ao486/defines.v"] }
foreach f [get_files -filter {FILE_TYPE == Verilog && NAME !~ *bd_wrapper.v}] {
  set fh [open $f r]; set ftxt [read $fh]; close $fh
  regsub -all -line {//.*$} $ftxt "" ftxt_nc
  if { ![regexp {\mdo\M} $ftxt_nc] } {
    set_property file_type SystemVerilog $f
  }
}
catch { set_property library altera_mf [get_files *altera_mf_components.vhd] }
catch { set_property file_type {VHDL 2008} [get_files -quiet *bram.vhd] }
catch { set_property file_type {Memory Initialization Files} [get_files -quiet *.hex] }
set_property include_dirs [list "$repo_root/rtl" "$upstream_core_dir" "$upstream_core_dir/rtl/ao486" "$upstream_core_dir/rtl" "$upstream_core_dir/sys" "$upstream_core_dir/rtl/ao486/pipeline" "$upstream_core_dir/rtl/ao486/memory" "$upstream_core_dir/rtl/cache" "$upstream_core_dir/rtl/soc/uart" "$upstream_core_dir/rtl/soc/sound/opl3" "$upstream_core_dir/rtl/soc/sound" "$upstream_core_dir/rtl/soc/gus" "$upstream_core_dir/rtl/common" "$upstream_core_dir/rtl/soc"] [current_fileset]
set_property verilog_define [list MISTER_FB=1 MISTER_FB_PALETTE=1] [current_fileset]
add_files -fileset constrs_1 -norecurse "$krister_template_dir/vivado/kv260_template.xdc"
update_compile_order -fileset sources_1
create_bd_design "mister_ao486_kv260_bd"
set ps [create_bd_cell -type ip -vlnv xilinx.com:ip:zynq_ultra_ps_e:* zynq_ps]
catch { apply_bd_automation -rule xilinx.com:bd_rule:zynq_ultra_ps_e -config {apply_board_preset "1"} $ps }
set_property -dict [list \
  CONFIG.PSU__DDRC__CWL {12} CONFIG.PSU__FPGA_PL0_ENABLE {1} CONFIG.PSU__CRL_APB__PL0_REF_CTRL__FREQMHZ {100} \
  CONFIG.PSU__FPGA_PL1_ENABLE {1} CONFIG.PSU__CRL_APB__PL1_REF_CTRL__FREQMHZ {100} \
  CONFIG.PSU__USE__M_AXI_GP0 {0} CONFIG.PSU__USE__M_AXI_GP1 {0} CONFIG.PSU__USE__M_AXI_GP2 {1} \
  CONFIG.PSU__USE__S_AXI_GP2 {1} CONFIG.PSU__USE__S_AXI_GP3 {1} CONFIG.PSU__USE__S_AXI_GP4 {0} CONFIG.PSU__USE__S_AXI_GP5 {0} \
  CONFIG.PSU__SAXIGP2__DATA_WIDTH {64} CONFIG.PSU__SAXIGP3__DATA_WIDTH {64} \
  CONFIG.PSU__DISPLAYPORT__PERIPHERAL__ENABLE {1} CONFIG.PSU__USE__VIDEO {1} CONFIG.PSU__USE__AUDIO {1} ] $ps
set tmpl [create_bd_cell -type module -reference kv260_template_bd_wrapper template_0]
set rst_ps [create_bd_cell -type ip -vlnv xilinx.com:ip:proc_sys_reset:* rst_ps_100m]
connect_bd_net [get_bd_pins zynq_ps/pl_clk0] [get_bd_pins rst_ps_100m/slowest_sync_clk]
connect_bd_net [get_bd_pins zynq_ps/pl_resetn0] [get_bd_pins rst_ps_100m/ext_reset_in]
connect_bd_net [get_bd_pins zynq_ps/pl_clk0] [get_bd_pins template_0/pl_clk0] [get_bd_pins zynq_ps/maxihpm0_lpd_aclk] [get_bd_pins zynq_ps/saxihp0_fpd_aclk] [get_bd_pins zynq_ps/saxihp1_fpd_aclk]
connect_bd_net [get_bd_pins zynq_ps/pl_clk1] [get_bd_pins template_0/pl_clk1]
connect_bd_net [get_bd_pins template_0/clk_dp_out] [get_bd_pins zynq_ps/dp_video_in_clk]
connect_bd_net [get_bd_pins zynq_ps/pl_resetn0] [get_bd_pins template_0/pl_resetn]
connect_bd_net [get_bd_pins template_0/dp_live_video_in_pixel1] [get_bd_pins zynq_ps/dp_live_video_in_pixel1]
connect_bd_net [get_bd_pins template_0/dp_live_video_in_hsync] [get_bd_pins zynq_ps/dp_live_video_in_hsync]
connect_bd_net [get_bd_pins template_0/dp_live_video_in_vsync] [get_bd_pins zynq_ps/dp_live_video_in_vsync]
connect_bd_net [get_bd_pins template_0/dp_live_video_in_de] [get_bd_pins zynq_ps/dp_live_video_in_de]
connect_bd_net [get_bd_pins template_0/clk_aud_out] [get_bd_pins zynq_ps/dp_s_axis_audio_clk]
connect_bd_intf_net [get_bd_intf_pins template_0/dp_audio] [get_bd_intf_pins zynq_ps/S_AXIS_AUDIO]
set sc_ctrl [create_bd_cell -type ip -vlnv xilinx.com:ip:smartconnect:* sc_ctrl]
set_property -dict [list CONFIG.NUM_SI {1} CONFIG.NUM_MI {1} CONFIG.NUM_CLKS {2}] $sc_ctrl
connect_bd_net [get_bd_pins zynq_ps/pl_clk0] [get_bd_pins sc_ctrl/aclk]
connect_bd_net [get_bd_pins template_0/clk_sys_out] [get_bd_pins sc_ctrl/aclk1]
connect_bd_net [get_bd_pins rst_ps_100m/peripheral_aresetn] [get_bd_pins sc_ctrl/aresetn]
connect_bd_intf_net [get_bd_intf_pins zynq_ps/M_AXI_HPM0_LPD] [get_bd_intf_pins sc_ctrl/S00_AXI]
connect_bd_intf_net [get_bd_intf_pins sc_ctrl/M00_AXI] [get_bd_intf_pins template_0/s_axi]
set sc_ddram [create_bd_cell -type ip -vlnv xilinx.com:ip:smartconnect:* sc_ddram]
set_property -dict [list CONFIG.NUM_SI {1} CONFIG.NUM_MI {1} CONFIG.NUM_CLKS {2}] $sc_ddram
connect_bd_net [get_bd_pins zynq_ps/pl_clk0] [get_bd_pins sc_ddram/aclk]
connect_bd_net [get_bd_pins template_0/ddram_clk_out] [get_bd_pins sc_ddram/aclk1]
connect_bd_net [get_bd_pins rst_ps_100m/peripheral_aresetn] [get_bd_pins sc_ddram/aresetn]
connect_bd_intf_net [get_bd_intf_pins template_0/m_axi_ddram] [get_bd_intf_pins sc_ddram/S00_AXI]
connect_bd_intf_net [get_bd_intf_pins sc_ddram/M00_AXI] [get_bd_intf_pins zynq_ps/S_AXI_HP0_FPD]
set sc_sdram [create_bd_cell -type ip -vlnv xilinx.com:ip:smartconnect:* sc_sdram]
set_property -dict [list CONFIG.NUM_SI {1} CONFIG.NUM_MI {1} CONFIG.NUM_CLKS {2}] $sc_sdram
connect_bd_net [get_bd_pins zynq_ps/pl_clk0] [get_bd_pins sc_sdram/aclk]
connect_bd_net [get_bd_pins template_0/clk_sys_out] [get_bd_pins sc_sdram/aclk1]
connect_bd_net [get_bd_pins rst_ps_100m/peripheral_aresetn] [get_bd_pins sc_sdram/aresetn]
connect_bd_intf_net [get_bd_intf_pins template_0/m_axi_sdram] [get_bd_intf_pins sc_sdram/S00_AXI]
connect_bd_intf_net [get_bd_intf_pins sc_sdram/M00_AXI] [get_bd_intf_pins zynq_ps/S_AXI_HP1_FPD]
assign_bd_address
set ctrl_seg [get_bd_addr_segs -of_objects [get_bd_addr_spaces zynq_ps/Data] -filter {NAME =~ *template_0*}]
if { [llength $ctrl_seg] > 0 } { set_property offset 0x80000000 $ctrl_seg; set_property range 16K $ctrl_seg }
validate_bd_design
save_bd_design
make_wrapper -files [get_files $build_dir/$proj_name.srcs/sources_1/bd/mister_ao486_kv260_bd/mister_ao486_kv260_bd.bd] -top
add_files -norecurse $build_dir/$proj_name.gen/sources_1/bd/mister_ao486_kv260_bd/hdl/mister_ao486_kv260_bd_wrapper.v
set_property top mister_ao486_kv260_bd_wrapper [current_fileset]
set xdc_clk "$build_dir/core_async_clks.xdc"
set xfh [open $xdc_clk w]
puts $xfh {set_clock_groups -asynchronous -group [get_clocks -quiet -of_objects [get_pins -quiet -hier -filter {NAME =~ *u_clk/u_mmcm/CLKOUT0}]] -group [get_clocks -quiet -include_generated_clocks -of_objects [get_pins -quiet -hier -filter {NAME =~ *u_clk/u_mmcm_dp/CLKOUT0}]] -group [get_clocks -quiet -include_generated_clocks -of_objects [get_pins -quiet -hier -filter {NAME =~ *u_core_emu*/u_mmcm/CLKOUT*}]]}
close $xfh
add_files -fileset constrs_1 -norecurse $xdc_clk
launch_runs synth_1 -jobs 4
wait_on_run synth_1
if { [get_property PROGRESS [get_runs synth_1]] != "100%" } { error "synth_1 failed for ao486" }
set tmpl_dcp_src "$build_dir/$proj_name.runs/mister_ao486_kv260_bd_template_0_0_synth_1/mister_ao486_kv260_bd_template_0_0.dcp"
set tmpl_dcp_dst "$build_dir/$proj_name.gen/sources_1/bd/mister_ao486_kv260_bd/ip/mister_ao486_kv260_bd_template_0_0/mister_ao486_kv260_bd_template_0_0.dcp"
if { [file exists $tmpl_dcp_src] && ![file exists $tmpl_dcp_dst] } { file copy -force $tmpl_dcp_src $tmpl_dcp_dst }
set_property STEPS.WRITE_BITSTREAM.ARGS.BIN_FILE true [get_runs impl_1]
launch_runs impl_1 -to_step write_bitstream -jobs 4
wait_on_run impl_1
if { [get_property PROGRESS [get_runs impl_1]] != "100%" } { error "impl_1 failed for ao486" }
open_run impl_1
report_utilization -file $build_dir/utilization_summary.rpt
report_timing_summary -file $build_dir/timing_summary.rpt
set wns [get_property SLACK [get_timing_paths -max_paths 1 -nworst 1 -setup]]
puts "KV260_BUILD_OK ao486 WNS=${wns}"
