#!/usr/bin/env bash
set -euo pipefail

VERSION="${1:-2127.1-A}"
TAG="AZAHAR_PLUS_${VERSION//./_}"
TAG="${TAG//-/_}"
SRC_URL="https://github.com/AzaharPlus/AzaharPlus/releases/download/${TAG}/azaharplus-${VERSION}-unified-source.tar.xz"
WORK_DIR="$(pwd)/.build_work"
OUT_DIR="$(pwd)/dist"

export PATH="/opt/homebrew/bin:$PATH"

echo "==> Checking dependencies (cmake, ninja, spirv-tools)..."
for pkg in cmake ninja spirv-tools; do
  if ! brew list "$pkg" >/dev/null 2>&1; then
    brew install "$pkg"
  fi
done

echo "==> Downloading AzaharPlus ${VERSION} unified source..."
rm -rf "$WORK_DIR"
mkdir -p "$WORK_DIR/src" "$OUT_DIR"
curl -fSL -o "$WORK_DIR/src.tar.xz" "$SRC_URL"
tar -xf "$WORK_DIR/src.tar.xz" -C "$WORK_DIR/src" --strip-components=1

echo "==> Configuring CMake (arm64, Libretro)..."
cmake -G Ninja \
  -DENABLE_LIBRETRO=ON \
  -DCMAKE_BUILD_TYPE=Release \
  -DCMAKE_OSX_ARCHITECTURES=arm64 \
  -DCMAKE_OSX_DEPLOYMENT_TARGET=11.0 \
  -DCMAKE_PREFIX_PATH=/opt/homebrew \
  -S "$WORK_DIR/src" \
  -B "$WORK_DIR/build"

echo "==> Compiling azahar_libretro..."
cmake --build "$WORK_DIR/build" --target azahar_libretro -j "$(sysctl -n hw.ncpu)"

DYLIB="$WORK_DIR/build/bin/Release/azahar_libretro.dylib"
strip -x "$DYLIB"
codesign --force --sign - "$DYLIB"

cp -f "$DYLIB" "$OUT_DIR/azahar_libretro.dylib"
(cd "$OUT_DIR" && zip -9 -o azahar_libretro.dylib.zip azahar_libretro.dylib)

echo "==> Done! Output:"
ls -lh "$OUT_DIR/azahar_libretro.dylib" "$OUT_DIR/azahar_libretro.dylib.zip"
