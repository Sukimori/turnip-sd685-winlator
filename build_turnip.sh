#!/usr/bin/env bash
set -e
WORKDIR="$(pwd)"
MESA_DIR="$WORKDIR/mesa_src"
BUILD_DIR="$WORKDIR/mesa_build"
OUTPUT_ZIP="$WORKDIR/Turnip-SD685-Winlator11.zip"
if [ ! -d "$MESA_DIR" ]; then git clone --depth=1 https://gitlab.freedesktop.org/mesa/mesa.git "$MESA_DIR"; else cd "$MESA_DIR" && git pull && cd "$WORKDIR"; fi
git -C "$MESA_DIR" apply "$WORKDIR/sd685_adreno610_opt.patch" 2>/dev/null || true
rm -rf "$BUILD_DIR"
meson setup "$BUILD_DIR" "$MESA_DIR" --cross-file "$WORKDIR/android-cross.txt" --buildtype=release -Dplatforms=android -Dplatform-sdk-version=29 -Dandroid-stub=true -Dgallium-drivers= -Degl=disabled -Dglx=disabled -Dgles1=disabled -Dgles2=disabled -Dopengl=false -Dvulkan-drivers=freedreno -Dfreedreno-kmds=kgsl -Db_lto=false -Db_ndebug=true -Dcpp_rtti=false -Dshader-cache=enabled -Dvalgrind=disabled -Dspirv-tools=disabled -Dzstd=disabled -Dlibunwind=disabled
ninja -C "$BUILD_DIR" -j$(nproc)
cp "$BUILD_DIR/src/freedreno/vulkan/libvulkan_freedreno.so" "$WORKDIR/libvulkan_freedreno.so"
/opt/android-ndk/toolchains/llvm/prebuilt/linux-x86_64/bin/llvm-strip "$WORKDIR/libvulkan_freedreno.so"
rm -f "$OUTPUT_ZIP"
zip -j "$OUTPUT_ZIP" "$WORKDIR/libvulkan_freedreno.so" "$WORKDIR/meta.json"
git -C "$MESA_DIR" apply "$WORKDIR/sd685_adreno610_opt.patch" 2>/dev/null || true
rm -rf "$BUILD_DIR" "$WORKDIR/libvulkan_freedreno.so"
echo "Selesai: $OUTPUT_ZIP"
