#!/bin/bash
set -e

export PATH="$(pwd)/toolchain/clang/host/linux-x86/clang-r416183b/bin:$(pwd)/toolchain/build/build-tools/path/linux-x86:$(pwd)/toolchain/prebuilts/gas/linux-x86:$PATH"
export BUILD_NUMBER=S711BXXSHGZG1

COMMON_FLAGS=(
  O=out
  PLATFORM_VERSION=12
  ANDROID_MAJOR_VERSION=s
  LLVM=1
  LLVM_IAS=1
  ARCH=arm64
  TARGET_SOC=s5e9925
  CROSS_COMPILE=aarch64-linux-gnu-
  HOSTCFLAGS="-I/usr/include/openssl-1.1"
  HOSTLDFLAGS="-L/usr/lib/openssl-1.1 -Wl,-rpath=/usr/lib/openssl-1.1"
)

make "${COMMON_FLAGS[@]}" s5e9925-r11sksx_defconfig
make "${COMMON_FLAGS[@]}" olddefconfig
make "${COMMON_FLAGS[@]}" -j$(nproc) Image
