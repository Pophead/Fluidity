# Fluidity 中文版

> **修改版本声明：** 本分支是基于上游 Fluidity 的修改版本，包含简体中文界面与文档修改。修改日期：2026-12-27。项目许可为 GPL-3.0；请同时保留上游版权/许可声明及第三方组件各自的许可证文件。

Fluidity 是一款用于实时调整 SpringBoard App 打开与关闭动画速度的 iOS 应用。项目使用 Terminus 内核漏洞利用与 RemoteCall 技术。

> **安全提示：** 本项目仅允许在明确列出的设备型号与系统 Build 组合上启用动画调整。不要通过修改版本白名单来绕过兼容性检测，也不要将其他设备或系统版本的底层适配数据直接套用。

## 源码当前列出的兼容组合（不代表独立实机验证）

| 设备 | 设备标识 | iOS 版本 | Build |
| --- | --- | --- | --- |
| iPhone Duo | `iPhone19,4` | 27.1 | `24A94425` |
| iPhone 18 Pro | `iPhone19,2` | 27.0.1 | `24A446` |
| iPhone 17 Pro | `iPhone18,1` | 27.2.1 | `24B156` |
| iPhone Air | `iPhone18,4` | 27.2.1 | `24B156` |

**特别说明：** iPhone Air + iOS 27.0.1（Build `24A446`）不在当前源码列出的兼容组合中，因此必须保持禁用状态。源码配置不等于独立实机验证；不得仅修改设备白名单或复用其他机型的偏移数据来宣称支持。

## 使用方法

1. 在 Xcode 中打开 `Fluidity.xcodeproj`，设置自己的开发团队。
2. 不要将源码列出的兼容组合视为实机验证结论；当前仓库没有提供这些组合的独立真机验证记录。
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
- `Fluidity/remotecall/duo_milestone.{h,m}`：RemoteCall 核心实现与动画速度逻辑
- `Fluidity/remotecall/duo_worker_io.{h,m}`：经过认证的 Worker I/O
- `Fluidity/remotecall/offsets_24a94425.h`：精确的 x1 目标布局数据
- `sources/krw`、`sources/kaslr`：Terminus 内核读写与 KASLR 恢复
- `resources/`：ANE HWX 模板
- `third_party/`：第三方依赖；来源、版本及许可证见 `third_party/README.md`

## 致谢

本项目基于 0xjohnny 的 Terminus，并致谢以下项目贡献者与研究人员：

- 0xjohnny：ANE 内核漏洞利用
- ecc521：释放页面 KASLR slide 解析器
- forcequit：RemoteCall 相关工作
- htrowii：ANE 研究
- weezerOSINT 和 Zword：相关研究与贡献
- Alfie CG：libgrabkernel2
- opa334：XPF 和 Dopamine
- wh1te4ever：darksword-kexploit-fun
- Siguza：libkrw

## 修改版本说明

本仓库是基于上游 Fluidity/Terminus 项目制作的修改版本，包含简体中文界面与文档调整。该修改分支的相关修改记录自 2026-12-27 起维护；上游作者及贡献者信息见上方「致谢」。

## 许可证

Fluidity 使用 GNU General Public License v3.0（GPL-3.0）。详见 [`LICENSE.txt`](LICENSE.txt)。`third_party/` 中的依赖保留各自许可证及原版权声明；其来源、固定提交和许可证见 [`third_party/README.md`](third_party/README.md)。如对外分发修改版本，还需逐项核对 GPL-3.0 对修改标记、版权/许可声明、对应源代码及适用时安装信息的要求；本说明不构成法律意见或分发合规结论。
