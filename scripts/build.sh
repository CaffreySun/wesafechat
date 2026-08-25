#!/bin/bash
set -e
cd "$(dirname "$0")/.."

BUILD_DIR="${1:-build}"
APP_NAME="WeSafeChat"
APP_BUNDLE="${BUILD_DIR}/${APP_NAME}.app"
CONTENTS="${APP_BUNDLE}/Contents/MacOS"

echo "==> 清理旧构建..."
rm -rf "$APP_BUNDLE"
mkdir -p "$CONTENTS"

echo "==> 编译 ${APP_NAME} (universal)..."
swiftc main.swift src/*.swift src/logic/*.swift -o "${CONTENTS}/${APP_NAME}-arm64" \
  -target arm64-apple-macosx13.0 \
  -framework Cocoa -framework ServiceManagement
swiftc main.swift src/*.swift src/logic/*.swift -o "${CONTENTS}/${APP_NAME}-x86_64" \
  -target x86_64-apple-macosx13.0 \
  -framework Cocoa -framework ServiceManagement
lipo -create "${CONTENTS}/${APP_NAME}-arm64" "${CONTENTS}/${APP_NAME}-x86_64" \
  -output "${CONTENTS}/${APP_NAME}"
rm -f "${CONTENTS}/${APP_NAME}-arm64" "${CONTENTS}/${APP_NAME}-x86_64"

echo "==> 复制 Info.plist..."
BUILD_VERSION=$(date +%y%m%d%H%M)
cp Info.plist "${APP_BUNDLE}/Contents/Info.plist"
/usr/libexec/PlistBuddy -c "Set :CFBundleVersion ${BUILD_VERSION}" "${APP_BUNDLE}/Contents/Info.plist"
echo "    CFBundleVersion = ${BUILD_VERSION}"

echo "==> 生成应用图标..."
ICONSET="${BUILD_DIR}/AppIcon.iconset"
mkdir -p "$ICONSET"
sips -z 16 16   resources/logo.png --out "${ICONSET}/icon_16x16.png"
sips -z 32 32   resources/logo.png --out "${ICONSET}/icon_16x16@2x.png"
sips -z 32 32   resources/logo.png --out "${ICONSET}/icon_32x32.png"
sips -z 64 64   resources/logo.png --out "${ICONSET}/icon_32x32@2x.png"
sips -z 128 128 resources/logo.png --out "${ICONSET}/icon_128x128.png"
sips -z 256 256 resources/logo.png --out "${ICONSET}/icon_128x128@2x.png"
sips -z 256 256 resources/logo.png --out "${ICONSET}/icon_256x256.png"
sips -z 512 512 resources/logo.png --out "${ICONSET}/icon_256x256@2x.png"
sips -z 512 512 resources/logo.png --out "${ICONSET}/icon_512x512.png"
sips -z 1024 1024 resources/logo.png --out "${ICONSET}/icon_512x512@2x.png"
iconutil -c icns "$ICONSET" -o "AppIcon.icns"
mkdir -p "${APP_BUNDLE}/Contents/Resources"
cp AppIcon.icns "${APP_BUNDLE}/Contents/Resources/AppIcon.icns"
rm -rf "$ICONSET" AppIcon.icns

echo "==> 构建完成: ${APP_BUNDLE}"
