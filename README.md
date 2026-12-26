# ao486 (486 PC) for KriSTer (AMD Kria KV260)

KV260 port of **ao486 (486 PC)** (`ao486`) built on the [`KriSTer-devel`](https://github.com/KriSTer-devel) FPGA framework.

## Verification Status

- **Category:** Computer
- **Status:** **VERIFIED LIVE HDMI PASS**
- **Live HDMI Output:** 360x256 (VGA) @ 60.00 Hz, AXI_ERR=0 (779 IDE0 sectors read, 31 written via EXT_BUS)
- **Test Media:** Bochs BIOS (boot0.rom) + VGA BIOS (boot1.rom) + bootable MS-DOS VHD via IDE0 EXT_BUS *(no ROMs or BIOS files are included in this repository)*
- **PLL:** VCO `900.000 MHz` (err `0.0000%`)

## Upstream Attribution

- **Upstream MiSTer Core:** [https://github.com/MiSTer-devel/ao486_MiSTer](https://github.com/MiSTer-devel/ao486_MiSTer)
- **Upstream Commit:** `7619c26e306f`

## Repository Layout

- `rtl/` — KV260-ported HDL sources (`pll.sv`, `emu_patched.sv`, `kv260_core_emu_adapter.sv`, and Vivado-patched upstream RTL)
- `kv260/` — Portable Vivado 2024.1 build Tcl (`build_ao486_kv260.tcl`), clock-domain constraints (`core_async_clks.xdc`), drop-in core manifest (`ao486.kvcore`), and `manifest.json`

## Building & Deploying

1. Clone the shared KriSTer base repositories alongside this core:
   ```bash
   git clone https://github.com/KriSTer-devel/Template_KriSTer.git
   git clone https://github.com/KriSTer-devel/Main_KriSTer.git
   git clone https://github.com/KriSTer-devel/AO486_KriSTer.git
   ```
2. Clone the upstream MiSTer core at commit `7619c26e306f`:
   ```bash
   git clone https://github.com/MiSTer-devel/ao486_MiSTer.git AO486_KriSTer/upstream
   git -C AO486_KriSTer/upstream checkout 7619c26e306f
   ```
3. Run Vivado 2024.1 in batch mode:
   ```bash
   export KRISTER_TEMPLATE_DIR="$(pwd)/Template_KriSTer"
   export UPSTREAM_CORE_DIR="$(pwd)/AO486_KriSTer/upstream"
   vivado -mode batch -source AO486_KriSTer/kv260/build_ao486_kv260.tcl
   ```
4. Deploy the generated `.bit.bin` and `kv260/ao486.kvcore` using `Main_KriSTer` (`kv260-hps-daemon` / `kv260-menu`), providing your own legally obtained ROMs on `/media/fat/games`.

## License & Media Policy

This repository contains **source code only**. No copyrighted ROMs, BIOSes, bitstreams, or screenshots are distributed here. Upstream RTL retains its original open-source license from `https://github.com/MiSTer-devel/ao486_MiSTer`.
