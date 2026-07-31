#!/bin/bash
set -e
cd "$(dirname "$0")/.."

VERSION="${1:?用法: bash scripts/package.sh <version>}"
BUILD_DIR="build"
ZIP_NAME="WeSafeChat-v${VERSION}.app.zip"

echo "==> 构建 ${VERSION}..."
bash scripts/build.sh "$BUILD_DIR"

echo "==> 打包 ${ZIP_NAME}..."
cd "$BUILD_DIR"
zip -rq "../${ZIP_NAME}" "WeSafeChat.app"
cd ..

SHA256=$(shasum -a 256 "$ZIP_NAME" | awk '{print $1}')
echo "==> 完成: ${ZIP_NAME}"
echo "    SHA256: ${SHA256}"
