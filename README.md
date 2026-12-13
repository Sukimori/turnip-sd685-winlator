# Custom Mesa Turnip Driver for Snapdragon 685 (Adreno 610)

Custom-compiled **Mesa Freedreno/Turnip** Vulkan driver optimized for **Qualcomm Snapdragon 685 (Adreno 610 GPU)** targeting **Winlator 11.x**.

## Technical Highlights
- **Target Architecture:** ARM64 (`aarch64-linux-android29`) cross-compiled on Arch Linux using LLVM/Clang 21 & Meson/Ninja.
- **Hardware-Specific Tuning:** Custom C++ patch (`sd685_adreno610_opt.patch`) targeting Adreno A610 subgroup alignment and KGSL (`-Dfreedreno-kmds=kgsl`).
- **Automated Build Pipeline:** Flat single-directory build system (`build_turnip.sh`) that compiles, strips debug symbols, packages Adrenotools `meta.json`, and publishes to GitHub Releases.

## Build Instructions (Arch Linux)
1. `chmod +x build_turnip.sh upload_github.sh`
2. `./build_turnip.sh`
3. `./upload_github.sh`
