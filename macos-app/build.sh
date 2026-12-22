#!/bin/zsh
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
SRC_DIR="$ROOT_DIR/macos-app"
APP_DIR="$ROOT_DIR/KAZE.app"
BUILD_TMP="$SRC_DIR/.build"
CACHE_DIR="$SRC_DIR/.cache"

rm -rf "$APP_DIR" "$BUILD_TMP/AppIcon.iconset"
mkdir -p "$APP_DIR/Contents/MacOS" "$APP_DIR/Contents/Resources" "$BUILD_TMP/AppIcon.iconset" "$CACHE_DIR"
export CLANG_MODULE_CACHE_PATH="$CACHE_DIR"
export SWIFT_MODULECACHE_PATH="$CACHE_DIR"
export TMPDIR="/tmp"

echo "1/4 Generating 1024x1024 Ukiyo-e macOS app icon..."
swiftc -O -module-cache-path "$CACHE_DIR" "$SRC_DIR/make_icon.swift" -framework AppKit -framework CoreGraphics -o "$BUILD_TMP/make_icon"
"$BUILD_TMP/make_icon" "$BUILD_TMP/icon_1024.png"

for sz in 16 32 128 256 512; do
  sips -z $sz $sz "$BUILD_TMP/icon_1024.png" --out "$BUILD_TMP/AppIcon.iconset/icon_${sz}x${sz}.png" >/dev/null
  sz2=$((sz * 2))
  sips -z $sz2 $sz2 "$BUILD_TMP/icon_1024.png" --out "$BUILD_TMP/AppIcon.iconset/icon_${sz}x${sz}@2x.png" >/dev/null
done

# Assemble Apple PNG-in-ICNS container directly (100% standards-compliant macOS .icns)
python3 - "$BUILD_TMP/AppIcon.iconset" "$APP_DIR/Contents/Resources/AppIcon.icns" <<'PY'
import os, struct, sys

iconset_dir, out_icns = sys.argv[1], sys.argv[2]
mapping = [
    (b"icp4", "icon_16x16.png"),
    (b"icp5", "icon_32x32.png"),
    (b"icp6", "icon_32x32@2x.png"),
    (b"ic07", "icon_128x128.png"),
    (b"ic08", "icon_256x256.png"),
    (b"ic09", "icon_512x512.png"),
    (b"ic10", "icon_512x512@2x.png"),
    (b"ic11", "icon_16x16@2x.png"),
    (b"ic12", "icon_32x32@2x.png"),
    (b"ic13", "icon_128x128@2x.png"),
    (b"ic14", "icon_256x256@2x.png"),
]
chunks = []
for ostype, fname in mapping:
    with open(os.path.join(iconset_dir, fname), "rb") as f:
        data = f.read()
    chunks.append(ostype + struct.pack(">I", len(data) + 8) + data)

body = b"".join(chunks)
with open(out_icns, "wb") as f:
    f.write(b"icns" + struct.pack(">I", len(body) + 8) + body)
PY

echo "2/4 Compiling native Swift macOS binary..."
swiftc -O -module-cache-path "$CACHE_DIR" "$SRC_DIR/KazeApp.swift" \
  -framework AppKit -framework WebKit \
  -o "$APP_DIR/Contents/MacOS/KAZE"

echo "3/4 Packaging Info.plist and embedded kaze.html..."
cp "$SRC_DIR/Info.plist" "$APP_DIR/Contents/Info.plist"
cp "$ROOT_DIR/kaze.html" "$APP_DIR/Contents/Resources/kaze.html"

echo "4/4 Stripping xattrs and ad-hoc signing KAZE.app..."
xattr -cr "$APP_DIR"
codesign --force --deep --sign - "$APP_DIR"

echo "Done! Standalone app built at: $APP_DIR"
ls -lh "$APP_DIR/Contents/MacOS/KAZE" "$APP_DIR/Contents/Resources/AppIcon.icns" "$APP_DIR/Contents/Resources/kaze.html"
