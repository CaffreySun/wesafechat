#!/bin/bash
set -e
cd "$(dirname "$0")"

APP_NAME="WeSafeChat"
BUILD_DIR="build"
INSTALL_TARGET="/Applications/${APP_NAME}.app"

echo "==> 编译..."
bash scripts/build.sh "$BUILD_DIR"

echo
read -r -p "是否安装到 /Applications 目录？(y/n) " choice < /dev/tty
if [[ "$choice" == "y" || "$choice" == "Y" ]]; then
    pkill -x "$APP_NAME" 2>/dev/null || true
    rm -rf "$INSTALL_TARGET"
    cp -R "${BUILD_DIR}/${APP_NAME}.app" /Applications/
    echo "==> 已安装到 ${INSTALL_TARGET}"

    read -r -p "是否立即运行？(y/n) " run_choice < /dev/tty
    if [[ "$run_choice" == "y" || "$run_choice" == "Y" ]]; then
        open "$INSTALL_TARGET"
        echo "==> 已启动"
    fi
fi

echo "==> 完成"
