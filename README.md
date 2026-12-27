# Fluidity 中文版

Fluidity 是一款用于实时调整 SpringBoard App 打开与关闭动画速度的 iOS 应用。项目使用 Terminus 内核漏洞利用与 RemoteCall 技术。

> **安全提示：** 本项目仅允许在明确列出的设备型号与系统 Build 组合上启用动画调整。不要通过修改版本白名单来绕过兼容性检测，也不要将其他设备或系统版本的底层适配数据直接套用。

## 已验证的设备组合

| 设备 | 设备标识 | iOS 版本 | Build |
| --- | --- | --- | --- |
| iPhone Duo | `iPhone19,4` | 27.1 | `24A94425` |
| iPhone 18 Pro | `iPhone19,2` | 27.0.1 | `24A446` |
| iPhone 17 Pro | `iPhone18,1` | 27.2.1 | `24B156` |
| iPhone Air | `iPhone18,4` | 27.2.1 | `24B156` |

**特别说明：** iPhone Air + iOS 27.0.1（Build `24A446`）目前不在已验证组合中。该组合必须保持禁用状态，直到对应适配经过独立验证。不得仅修改设备白名单或复用其他机型的偏移数据来宣称支持。

## 使用方法

1. 在 Xcode 中打开 `Fluidity.xcodeproj`，设置自己的开发团队。
2. 仅在上表列出的已验证设备与 Build 组合上构建、安装。
3. 设置 App 打开和关闭动画速度（`1.00x` 为系统默认值；较低数值会减慢动画，较高数值会加快动画）。
4. 点击 **应用到 SpringBoard**。

Fluidity 会解析 KASLR、初始化内核读写原语、连接应用内前台 Worker，并通过 RemoteCall 调整 SpringBoard 的动画设置。正常情况下无需重新启动 SpringBoard。

如果应用操作失败，请先重启设备，再进行进一步诊断。日志保存在 `Documents/Fluidity.log`，可在应用的「运行状态」区域查看。

## 构建要求

- 使用 Xcode 打开 `Fluidity.xcodeproj` 并设置 Development Team。
- 构建目标为 `arm64e`，最低系统版本为 iOS 27.0。
- 内核缓存由 vendored `libgrabkernel2` 按需从 Apple 固件 CDN 下载，并缓存在应用的 Caches 目录。

## 项目结构

- `Fluidity/FluidityApp.swift`、`ContentView.swift`：SwiftUI 应用界面
- `Fluidity/FluidityRun.m`、`bridging_header.h`：执行流程与界面状态回调
- `Fluidity/remotecall/`：RemoteCall 核心实现
- `sources/krw`、`sources/kaslr`：内核读写与 KASLR 相关实现
- `resources/`：ANE HWX 模板
- `third_party/`：第三方依赖

## 致谢

本项目基于 Terminus，并使用多个开源项目与研究成果。详细致谢请参阅上游项目说明。

## 许可证

Fluidity 使用 GNU General Public License v3.0（GPL-3.0）。详见 [`LICENSE.txt`](LICENSE.txt)。`third_party/` 中的依赖保留各自许可证。
