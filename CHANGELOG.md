# Changelog

All notable changes to WeSafeChat.


## [0.4.5] - 2026-12-31

### Changed
- 隐藏延时选项精简为 3、5、10、30、60 秒（原为 1~10 秒逐秒列出）
- 旧版本保存的延时若不在新选项内，启动时回退到默认值（无焦点 3 秒、无操作 5 秒）

## [0.4.4] - 2026-08-25

### Fixed
- 修复应用图标偏大的问题：内容按 macOS 规范缩至约 82% 并加透明安全边

## [0.4.3] - 2026-08-25

### Added
- 支持 Intel Mac：构建产物改为 arm64 + x86_64 通用二进制

## [0.4.2] - 2026-08-25

### Fixed
- 修复 macOS 13–15 无法启动（提示需要 macOS 26）的问题：编译时显式指定部署目标为 macOS 13.0

## [0.4.1] - 2026-08-25

### Fixed
- 修复 macOS 13–15 应用图标显示为方角的问题（图标源图加入圆角 alpha）

## [0.4.0] - 2026-07-23

### Changed
- 「启动/停止」总开关拆分为「无焦点隐藏」和「无操作隐藏」两个独立开关
- 失焦隐藏延时和无操作隐藏延时分开设置，各自有独立的 1~10 秒子菜单
- 失焦隐藏默认 3 秒，无操作隐藏默认 5 秒

### Added
- UserDefaults 数据升级机制（`schemaVersion` 驱动），`src/Migration.swift`

## [0.3.4] - 2026-07-16

### Changed
- 「关于」窗口改用系统原生 About 面板，右上角关闭按钮
- CFBundleVersion 改为构建时自动生成（yyMMddHHmm 格式）

### Added
- About 面板增加 MIT License 可点击链接
- 内容居中对齐

### Fixed
- 修复 About 面板链接无法点击的 cursor 冲突问题

## [0.3.3] - 2026-07-15

### Added
- 「关于」菜单项，点击显示应用信息窗口，含可点击的 GitHub 链接

### Removed
- Homebrew Cask 中已废弃的 Gatekeeper 绕过提示（postflight 已自动去除隔离属性）

## [0.3.2] - 2025-07-14

### Changed
- 重构：拆分 AppDelegate 到独立源文件 `src/AppDelegate.swift`

### Added
- GitHub Actions 自动发版工作流
- README 增加 Homebrew 安装说明

## [0.3.1] - 2025-07-13

### Added
- `scripts/release.sh` 构建打包脚本
- `.gitignore` 忽略构建产物

## [0.2.4] - 2025-07-12

### Fixed
- 修复 `install.sh` 中缺失的 `*)` case 标签

[0.4.5]: https://github.com/CaffreySun/wesafechat/compare/v0.4.4...v0.4.5
[0.4.4]: https://github.com/CaffreySun/wesafechat/compare/v0.4.3...v0.4.4
[0.4.3]: https://github.com/CaffreySun/wesafechat/compare/v0.4.2...v0.4.3
[0.4.2]: https://github.com/CaffreySun/wesafechat/compare/v0.4.1...v0.4.2
[0.4.1]: https://github.com/CaffreySun/wesafechat/compare/v0.4.0...v0.4.1
[0.4.0]: https://github.com/CaffreySun/wesafechat/compare/v0.3.4...v0.4.0
[0.3.4]: https://github.com/CaffreySun/wesafechat/compare/v0.3.3...v0.3.4
[0.3.3]: https://github.com/CaffreySun/wesafechat/compare/v0.3.2...v0.3.3
[0.3.2]: https://github.com/CaffreySun/wesafechat/compare/v0.3.1...v0.3.2
[0.3.1]: https://github.com/CaffreySun/wesafechat/compare/v0.3.0...v0.3.1
[0.2.4]: https://github.com/CaffreySun/wesafechat/compare/v0.2.3...v0.2.4
