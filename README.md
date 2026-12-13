# Custom Mesa Turnip Driver for Snapdragon 685 (Adreno 610)

Custom-compiled **Mesa Freedreno/Turnip** Vulkan driver optimized for **Qualcomm Snapdragon 685 (Adreno 610 GPU)** targeting **Winlator 11.x**.

## Download
Unduh driver siap pakai (`Turnip-SD685-Winlator11.zip`) melalui halaman **[Releases](../../releases/latest)**, lalu pasang via menu **Adrenotools / Graphics Driver** di Winlator 11.x.

## Technical Highlights
- **Target Architecture:** ARM64 (`aarch64-linux-android29`) cross-compiled on Arch Linux using LLVM/Clang 21 & Meson/Ninja.
- **Hardware-Specific Tuning:** Custom C++ patch (`sd685_adreno610_opt.patch`) targeting Adreno A610 subgroup alignment and KGSL (`-Dfreedreno-kmds=kgsl`).
- **Automated Build Pipeline:** Single-directory build system (`build_turnip.sh`) that compiles, strips debug symbols, and packages Adrenotools `meta.json`.

## Build Instructions (Arch Linux)
1. `chmod +x build_turnip.sh`
2. `./build_turnip.sh`
