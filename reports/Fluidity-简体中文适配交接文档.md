# Fluidity 简体中文版适配交接文档

> 最近更新：2026-12-27  
> 仓库：`Pophead/Fluidity`（用户 Fork；不修改上游 `RomashkaTea/Fluidity`）  
> 开发分支：`work/fluidity-cn-audit`  
> 当前记录基准 HEAD：`f8135eaf7cacb728c5e64ae4aeeb22a63f119541`

## 1. 项目目标与约束

- 目标设备：iPhone Air，设备标识 `iPhone18,4`。
- 系统：iOS 27.0.1，Build `24A446`。
- 目标交付：Fluidity 简体中文版，保留原有应用名称 Fluidity、主要功能和 GPL-3.0 许可要求。
- 用户界面语言：简体中文。
- 所有工作只在用户 Fork 的独立开发分支进行；不得直接修改上游仓库。
- 未经用户明确授权，不将开发分支合并到 `main`。
- 每推进一个实质步骤，必须同步更新本交接文档，确保跨对话可继续。

## 2. 仓库与分支状态

- 上游仓库：`RomashkaTea/Fluidity`
- 用户仓库：`Pophead/Fluidity`
- 开发分支：`work/fluidity-cn-audit`
- 文档创建前分支 HEAD：`f8135eaf7cacb728c5e64ae4aeeb22a63f119541`
- 本交接文档提交：`88dedb841227ad974eaec0a2de3eb4ce3d87b56f`
- 最近一次比较结果显示开发分支相对 `main`：ahead 5、behind 0；该比较发生在本次交接文档提交之前。文档提交后应重新比较确认。
- 已有变更涉及主界面、运行入口、应用显示名称和 README；尚未合并。

分支地址：
https://github.com/Pophead/Fluidity/tree/work/fluidity-cn-audit

## 3. 已完成事项

| 项目 | 状态 | 说明 |
|---|---|---|
| 独立开发分支 | 已创建 | `work/fluidity-cn-audit` |
| SwiftUI 主界面 | 已提交 | `Fluidity/ContentView.swift` 的主要界面文字已简体中文化 |
| 应用显示名称 | 已提交 | `Fluidity/info.plist` 显示名称为“Fluidity 中文版” |
| 项目 README | 已提交 | 中文项目说明、兼容性说明和构建说明 |
| 运行入口文字 | 已提交 | `Fluidity/FluidityRun.m` 中部分用户可见文字已中文化 |
| 设备与 Build 精确匹配 | 已检查 | 目标组合未被误放行，未知组合维持不支持状态 |
| 交接文档 | 本次新增 | 后续每个实质步骤持续更新 |

## 4. 兼容性审查结论

当前源码中的目标配置包含：

- `iPhone18,4 + 24B156`；
- `iPhone19,2 + 24A446`；
- 没有发现 `iPhone18,4 + 24A446` 的精确配置。

因此，用户设备组合 `iPhone18,4 / 24A446` **尚未得到项目配置支持或验证**。不能把另一设备的 `24A446` 配置套用到 iPhone Air，也不能把 iPhone Air 的 `24B156` 配置套用到当前 Build。

必须继续保持设备标识与系统 Build 的精确双重匹配；未验证组合应安全拒绝执行。不得通过放宽白名单、猜测参数或跳过校验来“适配”。

## 5. 当前未完成事项

1. 对所有面向用户的界面、错误提示和日志做完整字符串盘点。
2. 评估底层 Objective-C 模块中仍可能显示英文的日志和错误描述；仅在不改变程序行为的前提下翻译用户可见文本。
3. 检查简体中文文案的一致性、术语、占位符及格式化参数。
4. 对改动文件做完整静态审查，核对是否意外改变逻辑或兼容性保护。
5. 在具备适当 Apple 开发环境后执行 Xcode 编译；目前未编译。
6. IPA 签名与打包尚未执行。
7. iPhone Air 真机安装、启动和功能测试尚未执行。

## 6. 验证状态（必须如实报告）

- 代码提交：部分汉化变更已提交。
- 仓库差异：已检查部分差异；尚未完成全仓库审查。
- Xcode 编译：未执行，不能声称编译通过。
- IPA：未生成。
- 签名：未执行。
- 真机测试：未执行。
- 目标设备兼容：未验证；当前设备与 Build 组合不在精确支持表中。

## 7. 安全与变更边界

本项目涉及底层系统能力。后续工作限于安全的本地化、界面整理、兼容性拒绝逻辑检查、构建配置核对和静态审查。不得为用户当前未验证的设备组合猜测或移植底层地址、偏移、利用参数，也不得绕过安全保护。

翻译日志时应保留格式占位符（例如 `%@`、`%d`、`%s`）、错误码、日志键、函数名、系统符号和命令行参数，不改变其语义或执行流程。

## 8. 下一步执行顺序

1. 从当前分支最新 HEAD 重新读取文件，确认交接文档提交后的分支状态。
2. 按文件逐项检查用户可见字符串，区分 UI 文案、错误描述、诊断日志和内部标识。
3. 只提交不改变底层行为的本地化改动；每次提交后立即更新本交接文档。
4. 完成全仓库静态检查后，再评估可行的 Xcode 构建与签名路径。
5. 在获得针对 `iPhone18,4 / 24A446` 的可靠支持证据前，不生成或宣称可在该设备运行的适配版。

## 9. 交接规则

每次推进一个实质步骤后，必须同步更新本文件，并记录：
- 更新日期；
- 变更文件；
- Commit SHA；
- 已完成的检查；
- 未完成或未验证事项；
- 下一步唯一明确任务。

不得把计划写成已完成，不得把第三方或用户提供的测试报告描述为助手亲自执行的测试。

## 2026-12-27 增量记录：工作进程错误提示本地化

- 修改文件：`Fluidity/remotecall/duo_worker_io.m`。
- 提交：`a0e6832c5bfeb3c075abac7612d9b76a129a5d8e`。
- 本次仅翻译 22 处 Objective-C 错误描述字符串，覆盖工作进程连接、读取/写入参数、握手、TRO 脚本状态及阶段失败提示。
- 保留错误码、函数/变量名、日志格式、格式化占位符（如 `%@`、`%u`、`%d`、`0x%x`）及执行逻辑；未改动底层读写或脚本行为。
- 本次未执行 Xcode 编译、IPA 签名或 iPhone Air 真机验证；该设备标识与系统 Build 组合仍未获源码配置支持，不能宣称已适配。
- 后续继续盘点其余模块的用户可见提示，并逐文件审查；对底层利用/读写机制保持不变。

## 2026-12-27 增量记录：ZIP/文件解析错误提示本地化

- 修改文件：`third_party/partial/src/partial.m`。
- 代码提交：`9e2f8cdeacec82c40e0a1115ac02967f15bc57c6`。
- 本次替换 28 处英文错误/日志字符串，涉及 HTTP 状态码、范围请求支持、ZIP/ZIP64 目录标记与扩展字段、文件头、压缩数据获取及解压失败提示。
- 保留 HTTP/ZIP 技术名词、状态码、错误格式占位符（如 `%@`、`%ld`、`%x`、`%d`、`%u`、`%lu`、`%llu`）和解析逻辑；仅调整文案。
- 之前检查的 `sources/krw/krw.m`、`sources/krw/krw_api.m`、`sources/krw/transport.m` 仍有大量内部诊断/错误文本，尚未翻译；需进一步区分是否会展示给用户，避免改动底层机制或诊断协议。
- 本次未执行 Xcode 编译、IPA 签名或真机测试；iPhone Air 的 `iPhone18,4 / 24A446` 仍未获源码目标配置支持。

## 2026-12-27 增量记录：KRW API 错误提示本地化

- 修改文件：`sources/krw/krw_api.m`。
- 代码提交：`5273c273abd38176d0a2eb87d826a996601d295b`。
- 本次翻译 20 处 KRW API 错误描述，涉及初始化状态、地址范围校验、读写回读、临时区域恢复、套接字读写、批量会话及清理失败提示。
- 保留 KRW/ANE/kreadbuf/kwritebuf 等技术标识、错误状态与格式化占位符；未改动任何读写实现、调用参数或错误码。
- 已复核主界面兼容性提示与 `sources/krw/target_profile.m` 中设备/Build 条目一致：iPhone Air 的 `iPhone18,4 / 24A446` 不在支持条目中；`iPhone18,4 / 24B156` 不能视为同一组合。
- `sources/krw/krw.m` 与 `sources/krw/transport.m` 仍含大量内部诊断字符串，本轮未批量翻译，避免误动诊断协议或底层流程。
- 本次未执行 Xcode 编译、IPA 签名或真机验证。

## 2026-12-27 增量记录：ANE 传输错误提示本地化与配置复核

- 修改文件：`sources/krw/transport.m`。
- 代码提交：`e7b683e471b6b6a76dd08a83014577d13ff61bde`。
- 本次翻译 24 处 NSError 描述字符串，涵盖 ANE 传输、私有框架/选择器不可用、加载响应超时、卸载跟踪、加载准入及 H12 编译器克隆错误。
- 保留错误码、选择器、类名、技术标识和格式化占位符；未改动日志协议、传输流程或底层读写行为。未对结构化诊断日志进行批量替换。
- 复核 `Fluidity/ContentView.swift`：界面已明确提示当前设备组合不受支持并禁用应用操作；`sources/krw/target_profile.m` 未包含 `iPhone18,4 / 24A446`，仅有 `iPhone18,4 / 24B156`。两者不可混用。
- 初步查看 `Fluidity.xcodeproj/project.pbxproj`，本轮未执行 Xcode 构建或签名；构建设置仍需在可用 Xcode 环境中验证。
- 本轮未执行 Xcode 编译、IPA 签名或 iPhone Air 真机测试。

## 2026-12-27 增量记录：界面与 Xcode 工程静态复核

- 复核文件：`Fluidity/ContentView.swift`、`Fluidity/info.plist`、`Fluidity.xcodeproj/project.pbxproj`、`sources/krw/target_profile.m`、`sources/krw/krw.m`。
- 界面检查：主要用户可见 SwiftUI 文案为简体中文；设备提示明确列出已验证组合，并对 `iPhone18,4 / 24A446` 禁用应用操作。
- Info.plist 检查：`CFBundleDisplayName` 为“Fluidity 中文版”；文件引用路径与工程设置 `INFOPLIST_FILE = Fluidity/info.plist` 一致。
- Xcode 工程检查：iOS Deployment Target 为 27.0；仅声明 `iphoneos` 平台；Swift 版本 5.0；目标设备族设置为 iPhone+iPad（`1,2`）；自动签名配置为 Apple Development / Automatic。以上为静态配置读取，不代表成功构建或签名。
- 兼容性再次核对：`target_profile.m` 有 `iphone18,4-24B156`，没有 `iphone18,4-24A446`。严格匹配逻辑未发现放宽；不得将不同 Build 的配置复用。
- `sources/krw/krw.m` 存在大量英文失败原因、状态及诊断字符串。该文件属于底层 KRW/内核读写路径，当前未对其进行批量翻译或修改；后续若继续处理，只能在确认错误文本确实面向普通用户且不影响诊断/解析依赖后，单独评估。
- 本轮为静态审查，无代码变更、无代码 Commit。尚未执行 Xcode 编译、IPA 签名、安装或真机验证。

## 2026-12-27 增量记录：资源目录与剩余底层错误文本审查

- 复核文件：`Fluidity/FluidityApp.swift`、`Fluidity/Assets.xcassets/Contents.json`、`AccentColor.colorset/Contents.json`、`AppIcon.appiconset/Contents.json`、`sources/krw/hwx_layout.m`、`sources/krw/libkrw_conformance.m`、`third_party/libgrabkernel2/src/appledb.m`、`Fluidity/remotecall/duo_milestone.m`。
- App 入口没有额外用户可见英文界面文案；资源目录未发现待翻译文本。AppIcon 资源清单指向 `appicon-1024.png`，当前仅核对清单，未对图标视觉内容作评价。
- `appledb.m` 未发现明显面向用户的英文输出。
- `hwx_layout.m` 的错误字符串属于 HWX 二进制布局解析/参数验证错误；`libkrw_conformance.m` 与 `duo_milestone.m` 的字符串主要是内核读写、Mach 端口、线程状态、PAC/TRO、传输阶段和 conformance 诊断。它们位于底层执行/诊断路径，尚未证实会直接呈现在普通用户界面，因此本轮不翻译、不修改，避免改变诊断可读性或机器处理约定。
- 本轮未发现需要安全修改的额外 UI 本地化项；无代码提交。资源 JSON 结构可读，但未运行 Xcode asset catalog 编译器。
- 验证状态不变：未执行 Xcode 编译、IPA 签名、安装或 iPhone Air 真机测试；设备 `iPhone18,4 / 24A446` 仍不在精确 Build 白名单中。

## 2026-12-27 增量记录：与 main 的变更差异及许可证文件审查

- 比较范围：`main...work/fluidity-cn-audit`，GitHub Compare 返回分支 ahead 17、behind 0；共 9 个变更文件（8 个现有代码/说明文件 + 本交接文档）。本轮对 8 个现有文件逐一读取 main 与工作分支版本并比对变更行。
- `ContentView.swift`：差异集中于英文界面字符串简体中文化、设备兼容性提示扩充，以及将闭包内调用改为显式 `self.finishPhase(newPhase)`；未观察到动画参数、调用流程或状态枚举数值被改变。
- `FluidityRun.m`：差异为失败提示、日志描述中文化；调用参数与流程未见变化。
- `info.plist`：仅将显示名称从 `Fluidity` 改为 `Fluidity 中文版`。
- `duo_worker_io.m`、`krw_api.m`、`transport.m`、`partial.m`：逐行差异均为错误/日志描述文本替换；格式化占位符、错误码、函数调用和文件行数保持一致。此为文本差异审查，不等于编译或运行时验证。
- `README.md`：中文化同时对原文做了压缩，原 README 的逐项致谢名单与部分项目结构细节被简化；第三方依赖来源/版本仍保存在 `third_party/README.md`。建议后续恢复完整上游致谢名单，避免本地化时无意丢失作者归属信息。
- 许可证文件检查：根目录 `LICENSE.txt` 仍是 GNU GPL v3 正文；`third_party/libgrabkernel2/LICENSE` 与 `third_party/partial/LICENSE` 均保留 MIT 许可文本；`third_party/README.md` 记录两项 vendored 依赖的来源仓库、提交和作者。
- 初步合规提醒（非法律意见）：若后续对外分发修改版，需进一步核对 GPLv3 对修改版标记、版权/许可声明、对应源代码和安装信息（如适用）的要求；目前不能仅凭仓库保留 LICENSE 文件就宣称分发义务已全部满足。README 的致谢信息建议补全。
- 本轮未改代码；无代码 Commit。分支未合并 main。未执行 Xcode 编译、IPA 签名、安装或真机测试。

## 2026-12-27 增量记录：恢复 README 上游致谢与项目结构信息

- 修改文件：`README.md`。
- 代码提交：`e9c7ae17b8d7683f8ee800107a41fd03324ece8c`。
- 恢复原英文 README 中的完整致谢对象与贡献方向，并翻译为简体中文：0xjohnny、ecc521、forcequit、htrowii、weezerOSINT、Zword、Alfie CG、opa334、wh1te4ever、Siguza；保留原项目/工具名称及拼写。
- 同时补回原 README 的详细项目结构条目，包括 duo_milestone、duo_worker_io、offsets_24a94425.h 的说明，并明确第三方依赖来源、版本与许可证见 `third_party/README.md`。
- 本次仅修改 README 文档，不涉及代码、兼容性白名单或底层实现。已重新读取 README，确认致谢名单和项目结构段落已写入。
- 未执行 Xcode 编译、IPA 签名或真机测试；iPhone Air / iOS 27.0.1（Build 24A446）仍不在已验证组合内。

## 2026-12-27 增量记录：全量本地化遗漏复查

- 复查范围：当前分支 Swift / Objective-C 源码、Info.plist、README、第三方 partial 与 libgrabkernel2 源码中的字符串、错误构造和日志调用；本轮重点复核此前已本地化的 `third_party/partial/src/partial.m`。
- 发现 ZIP/文件解析组件仍残留 7 类会进入 NSError 的英文错误描述：文件大小未知/为零、ZIP 扩展字段过小/过大、文件加密、数据描述符、存储文件压缩大小与原始大小不一致。已全部翻译为简体中文，并保留格式化占位符与错误处理逻辑。
- 相关代码提交：`880f08212d76658a2cf50d64bb31b6f4b33ba7db`（首次补齐）及 `9d72d0c935b183cab757703c037e410634065417`（修正重复出现字符串并完成所有对应位置替换）。最终复读文件后，剩余匹配项中的英文仅为 HTTP 状态码、ZIP/zlib 技术名词、变量/格式占位符等，不再是未翻译的普通错误句子。
- 复核发现 `duo_milestone.m`、`krw.m`、`hwx_layout.m`、`libkrw_conformance.m` 中仍存在大量英文错误与诊断字符串，主要涉及 RemoteCall、Mach、PAC/TRO、内核读写、HWX 二进制布局和一致性验证。它们属于底层诊断/错误传播路径，当前未确认全部直接面向普通用户；为避免在高风险底层代码中进行大范围文案替换，本轮不修改这些文件。后续如要翻译，应先逐项确认错误是否会呈现在界面，再做最小范围字符串变更并单独审查。
- `third_party/libgrabkernel2` 未发现明确的普通用户界面文案；其余字符串主要为固件数据字段、URL、系统名称和调试输出。
- 本轮未修改设备配置、内核读写逻辑、偏移表、利用流程或安全检查。
- 未执行 Xcode 编译、IPA 签名或真机测试；iPhone Air / iOS 27.0.1（Build 24A446）仍不在已验证组合内。

## 2026-12-27 增量记录：静态审查发现并修正通用兼容性提示

- 对 `main...work/fluidity-cn-audit` 做完整文件清单核对：当前比较为 ahead 23、behind 0；共 9 个变更路径（含本交接文档）。逐文件对比确认除 README、SwiftUI 闭包显式 `self` 修正外，现有代码文件改动均为用户可见文案替换；未观察到错误码、格式化参数、函数调用参数或流程结构变更。
- 核对 RemoteCall 运行时精确目标选择逻辑：`offsets_24a94425.h` 仅为 iPhone19,4/24A94425、iPhone19,2/24A446、iPhone18,1/24B156、iPhone18,4/24B156 返回 RemoteCall offsets；其他组合返回 Unsupported。故 README/界面列出的四组是 RemoteCall 明确允许的组合。注意 `target_profile.m` 中还有更多 KRW 初始化 profile，不能将其误读为完整 RemoteCall 动画功能支持。
- 用户设备 iPhone18,4 / 24A446 不匹配上述任何 RemoteCall offsets；KRW profile 表中也没有 iPhone18,4/24A446 条目。当前 UI 通过 `FluidityIsSupportedDevice()` 获取支持状态，应用按钮 disabled，并且 `runAnimationSpeed` 与 Objective-C 执行入口均再次检查支持状态；底层目标匹配也采用精确 machine + build 双条件，未知组合返回不支持。未放宽任何门禁。
- 发现 SwiftUI 兼容性提示将用户当前设备 `iPhone18,4 / 24A446` 写死在通用 unsupported 提示中，安装到其他不支持设备时会误报。已仅修改该提示为“当前设备组合尚未列入已验证范围”，保留四组已验证组合说明与禁用行为。
- 修正提交：`c76a7a0a94f6e62193d7c938f14bf5dbe7af15ce`。修改后重新 fetch 验证：新提示存在，旧的写死设备文本不存在。无底层代码、偏移、利用流程或兼容性白名单修改。
- 许可证复核：根目录 GPL-3.0 正文仍在；`third_party/README.md` 记录 libgrabkernel2 与 partial 的上游来源、提交和 MIT 许可；各自许可证文件保留。README 致谢名单已恢复。
- 本轮为 GitHub 文件差异与源码静态检查，未运行 Xcode 编译、单元测试、IPA 签名、安装或真机验证。不得据此宣称构建或 iPhone Air/24A446 适配通过。

## 2026-12-27 增量记录：Xcode 工程依赖与资源引用复核

- 复核 `Fluidity.xcodeproj/project.pbxproj`（SHA `14500bbd60b37d16a3a3b2c6c9e79dd399f854c5`）：单一 iOS App target；Debug/Release 均设置 `SDKROOT=iphoneos`、`IPHONEOS_DEPLOYMENT_TARGET=27.0`、`ARCHS=arm64e`、`SWIFT_VERSION=5.0`、`INFOPLIST_FILE=Fluidity/info.plist`、`SWIFT_OBJC_BRIDGING_HEADER=Fluidity/bridging_header.h`；链接参数含 `-lcompression`、`-lz`；签名配置为 Automatic / Apple Development。静态配置不等于实际构建或签名成功。
- 将工程中所有 PBX 源码、头文件和资源引用与 Git tree 核对：引用的 39 项源码/头文件/HWX 模板/AppIcon 文件均存在；七个 HWX 模板资源均列入 Resources build phase；Assets.xcassets 列入资源阶段；AppIcon 清单引用的 `appicon-1024.png` 存在。未发现工程引用指向缺失路径。
- Bridging Header 的 FluidityPhase 枚举 raw value 0–8 与 SwiftUI Phase 对应值一致；公开函数声明与调用处的参数形态一致（静态接口核对，非编译验证）。
- 工程显式链接 UIKit.framework 与 IOKit.framework。对本轮纳入检查的 App、RemoteCall、KRW、KASLR 与 vendored Objective-C/C 文件未发现直接调用 IOKit API 的引用；目前不能据此断言 IOKit 链接是否可由当前 iOS SDK 接受，需真实 Xcode build log 判定。本轮不擅自删除链接项，以免未经构建验证改变工程依赖。
- `Fluidity/info.plist` 显示名为“Fluidity 中文版”；资产清单 JSON 结构字段完整。工程 `developmentRegion=en`，但当前 UI 文案由 SwiftUI 源码直接提供简体中文，并非依赖 .lproj 本地化目录。
- 发现 `third_party/README.md` 留有上游旧项目名 Terminus，已更正为 Fluidity；提交 `93682c27bc9f9c3c2b470cee92f26845897919af`，重新 fetch 验证新名称存在、旧名称不再出现。MIT 许可与来源信息保持不变。
- 本轮没有修改任何底层 KRW/RemoteCall/内核利用代码，也没有执行 Xcode build、测试、IPA 导出/签名或真机安装。由于该工程包含内核读写与利用执行链，后续仅继续进行 UI/文档/许可证/兼容性拒绝路径等非武器化审查；不提供使内核利用链可运行的构建修复、偏移适配、签名部署或执行指导。


## 2026-12-27 增量记录：区分源码兼容配置与独立实机验证

- 修改文件：`Fluidity/ContentView.swift`、`README.md`。
- 提交：ContentView `67c86e460654760bfe09d76797e559bae76527e5`；README `0319e041c41e1e46f0867c13a5ebb079bdb94c78`。
- 审查发现：原界面和 README 将源码中列出的设备/Build 精确匹配组合称为“已验证组合”，但仓库中没有这些组合的独立实机验证记录。源码允许匹配不等于实机验证通过。
- 已将界面及 README 表述调整为“源码当前列出的兼容组合（不代表独立实机验证）”，并在 README 明确说明当前仓库未提供独立真机验证记录；同时移除将其作为已验证设备进行构建/安装的误导性措辞。
- 修改仅限说明文字；未更改设备白名单、目标匹配、禁用状态、偏移数据、底层代码或执行流程。重新 fetch 验证两个文件均包含新表述。
- 用户设备 `iPhone18,4 / 24A446` 仍不在源码列出的兼容组合中，保持不支持。
- 本轮未执行 Xcode 编译、IPA 生成/签名、安装或真机测试。不能宣称任何设备组合已实机验证或当前用户设备已适配。
- 下一步：继续对 README、许可证与普通用户可见文案做静态一致性复核；不触碰内核利用链、底层适配或部署流程。


## 2026-12-27 增量记录：中文文案一致性与 GPL 声明静态复核

- 复核范围：当前分支的 `README.md`、`Fluidity/ContentView.swift`、根目录 `LICENSE.txt`、`third_party/README.md`、`third_party/libgrabkernel2/LICENSE` 与 `third_party/partial/LICENSE`。
- 发现 README 的 iPhone Air 特别说明和界面 unsupported 提示仍沿用“已验证组合/已验证范围”说法，与此前“源码兼容配置不等于独立实机验证”的修正不一致。已统一改为“当前源码列出的兼容组合”，并明确 iPhone Air + iOS 27.0.1 / Build 24A446 不在当前源码列出的兼容组合中。
- README 顶部新增修改版本声明，说明本分支基于上游 Fluidity、包含简体中文界面与文档修改，并标注修改日期 2026-12-27；同时提示保留上游版权/许可声明及第三方组件各自许可证文件。未虚构原作者或版权归属。
- 许可证文件静态核对：根目录 GPL-3.0 正文存在；libgrabkernel2 与 partial 的 MIT 许可证正文均保留；third_party README 仍列出两项依赖的来源仓库、固定提交和 MIT 许可。此项仅是文件存在性与声明一致性检查，不构成法律意见或完整分发合规结论。
- 文案边界：SpringBoard、KASLR、RemoteCall、Build、日志路径等属于产品/系统/技术标识，保留原文以避免误译；本轮没有宣称全仓库所有字符串已穷尽审查。
- 本轮修改仅涉及 `README.md` 与 `Fluidity/ContentView.swift` 的说明文字，没有更改任何底层 KRW/RemoteCall/内核利用代码、设备白名单、偏移、保护门禁或执行流程。
- 修改提交：README `24c1e665574ca066526ac35936da295e85698d3f`；ContentView `318f5808dc509c7c5ed5d4e4db52a1c2109e1389`。后续已重新 fetch 核对修改内容。
- 未执行 Xcode 编译、测试、IPA 生成/签名、安装或真机验证；不得据此宣称构建通过、分发合规或 iPhone Air 已适配。


## 2026-12-27 增量记录：简体中文文案与许可证声明一致性复核

- 复核文件：`README.md`、`LICENSE.txt`、`third_party/README.md`、`third_party/libgrabkernel2/LICENSE`、`third_party/partial/LICENSE`、`Fluidity/ContentView.swift`、`Fluidity/info.plist`。
- 许可证文件核对：根目录 `LICENSE.txt` 保留 GNU GPL v3.0 完整正文；两个 vendored 依赖各自的 MIT LICENSE 文件均保留版权行、许可授权条款和免责声明。第三方 README 记录了来源仓库、固定提交和许可证类型。
- README 一致性问题：发现 iPhone Air / iOS 27.0.1 / Build `24A446` 的说明仍写成“不在已验证组合中”，与前文“源码兼容配置不代表独立实机验证”的新口径不一致。已改为“不在源码当前列出的兼容组合中，且仓库没有提供该组合的独立实机验证记录”，并明确必须保持禁用。
- GPL 修改版本标记：README 新增“修改版本说明”，说明本仓库为基于上游 Fluidity/Terminus 的修改版本，包含简体中文界面和文档调整，并记录本修改分支维护日期为 2026-12-27；上游贡献者名单继续保留。
- 许可证说明补充：README 现在明确区分主项目 GPL-3.0 与第三方依赖各自许可证，并提醒对外分发前还需核对修改标记、版权/许可声明、对应源代码及适用时安装信息。该记录仅为仓库文件层面的静态核对，不构成法律意见或分发合规结论。
- README 提交：`c42234fb42b5602ca01a23579d715e191de969cd`。修改仅限文档；未更改源码、设备兼容配置、偏移、内核读写或执行逻辑。
- 尚待确认：仓库当前资料不足以独立确认所有上游代码文件应保留/补充的具体版权主体与年份，也未对未来二进制分发包的 Corresponding Source / Installation Information 进行完整核验；不得据此宣称分发合规审查已完成。
- 未执行 Xcode 编译、IPA 生成/签名、安装或真机测试；iPhone Air / `iPhone18,4 / 24A446` 仍不在源码兼容配置中。


## 2026-12-27 增量记录：应用内法律声明入口检查

- 对比上游 `main` 与本地化分支的 `Fluidity/ContentView.swift`。上游主界面及日志页面未发现版权、许可证、保修免责声明或“关于”入口；本地化分支也没有新增/删除此类入口。
- 根目录 `LICENSE.txt` 保留 GPL-3.0 完整正文。按 GPL-3.0 第 5(d) 节文本，若原程序的交互界面本身不显示 Appropriate Legal Notices，修改版本并非仅因修改就必须为该界面新增该类显示；此处仅记录许可证原文与当前源码界面的对应情况，不构成法律意见。
- 目前 README 已列出主项目 GPL-3.0、第三方依赖各自许可证及上游致谢。应用内未设置独立“关于/许可证”页面。就本轮静态核对而言，没有证据表明上游已有法律声明入口在本地化时被遗漏，因此本轮不改 SwiftUI 界面，避免引入非必要 UI 变更。
- 复核范围仅限 `ContentView.swift`、根目录 GPL 文件及 README；未对所有源文件逐项确认版权头、版权主体和年份，也未审核二进制分发包的完整合规义务。不能据此宣布法律合规审查完成。
- 本轮无代码修改、无应用功能变更。未执行 Xcode 编译、IPA 生成/签名、安装或真机测试；设备兼容性状态不变。


## 2026-12-27 增量记录：主界面简体中文用词一致性复核

- 复核范围：`Fluidity/ContentView.swift`、`Fluidity/FluidityApp.swift`、`Fluidity/FluidityRun.m`、`Fluidity/bridging_header.h`。重点检查直接显示在 SwiftUI 主界面、日志页面和运行状态中的文案；不将 API、函数名、系统符号、日志诊断标记和开发注释误判为用户界面翻译遗漏。
- 发现主界面动画速度控件仍混用“App 打开/关闭动画速度”和“应用打开/关闭动画”，与其他简体中文标签不够一致。已统一为“应用打开动画速度”“应用关闭动画速度”，并将说明文字中的“App 打开和关闭动画”统一为“应用打开和关闭动画”。
- 其余主界面、兼容性提示、运行状态、日志页空状态和关闭按钮均为简体中文；未发现需要在本轮直接修改的明显英文用户可见标签。
- `FluidityRun.m` 会将底层 NSError 的 `localizedDescription` 写入日志。其来源包含底层组件，本轮不批量改写错误文本，避免触碰内核读写/RemoteCall 相关实现；日志可能仍包含英文诊断内容。此项作为已知本地化边界记录。
- 本轮代码修改仅为三处 SwiftUI 用户可见文案替换，不改变状态机、参数、执行路径、设备兼容配置或底层实现。提交：`f541ff9a60faa73f5154336f3c77c4bc112e7d7c`。
- 未执行 Xcode 编译、IPA 生成/签名、安装或真机测试；不据此宣称构建通过或设备适配完成。


## 2026-12-27 增量记录：README、显示名称与状态提示术语一致性复核

- 复核范围：`README.md`、`Fluidity/info.plist`、`Fluidity/ContentView.swift`、`Fluidity/FluidityRun.m`，并抽查已汉化的 Worker I/O、KRW API、ANE transport 与 ZIP 解析错误描述。
- 界面标题此前仍有“App 动画速度”，已统一为“应用动画速度”；README 简介和操作说明中残留的“App”也已改为“应用”。相关提交：`e3ca076e1e8faa31efec1034e4e930079bf8fa14`、`b14340ad695b78744c3e859227a1a1b011c81ff5`。
- 应用显示名称 `CFBundleDisplayName` 为“Fluidity 中文版”，与 README 标题一致；主按钮“应用到 SpringBoard”、运行状态、兼容性警告和日志页空状态均为简体中文。兼容性表与界面提示中的设备标识、Build 组合一致；用户设备 iPhone18,4 / 24A446 仍明确不受当前源码配置支持，保持禁用，不作任何适配改动。
- `FluidityRun.m` 的本地错误提示为中文，但透传的 `error.localizedDescription` 可能来自底层组件，因此日志内容仍可能夹杂英文。技术标识如 SpringBoard、RemoteCall、KASLR、ANE、KRW、Worker、TRO、ZIP64、zlib、Build 和源码路径保留原文，不视为普通 UI 文案遗漏。
- 已汉化的 Worker I/O、KRW API、ANE transport 与 ZIP 解析错误文本整体使用简体中文，技术名词和格式化占位符按原样保留。本轮未改动这些底层文件。
- 本轮只修改一处 SwiftUI 区域标题和 README 两处术语，不涉及执行逻辑、兼容性数据、内核读写或 RemoteCall 实现。未执行 Xcode 编译、IPA 生成/签名、安装或真机测试；不据此宣称构建通过或设备适配完成。


## 2026-12-27 增量记录：README 与源码功能描述静态一致性审查

- 复核文件：`README.md`（SHA `5ae8a8eb7c552e11bdbe722ad725eca5c892f964`）、`Fluidity/ContentView.swift`（SHA `e16569b07b1ddeb60e30393c6aee7923584dff70`）、`Fluidity/info.plist`（SHA `02080c40ba7eb8a34f445dcbad8f9ff16f84fd75`）、`Fluidity/FluidityRun.m`（SHA `760ce021c93aa3db054d94e77408bed62058dd78`）及 `Fluidity.xcodeproj/project.pbxproj`（SHA `14500bbd60b37d16a3a3b2c6c9e79dd399f854c5`）。
- 项目名称与功能：README 的“Fluidity 中文版”与 Info.plist 的 `CFBundleDisplayName` 一致；README 所述 SpringBoard 应用打开/关闭动画速度，与主界面控件和说明相符。
- 交互文案：README 中的“应用到 SpringBoard”、运行状态区域和日志入口，与 SwiftUI 按钮标题、状态区域和“查看日志”按钮相符；日志路径 `Documents/Fluidity.log` 与 Objective-C 日志写入路径一致。空日志提示与执行后生成日志的界面行为相符。
- 参数说明：README 对 `1.00x` 为系统默认速度、低值减慢/高值加快的描述，与 UI footer 一致；README 没有声称具体滑块范围，因此没有发现范围描述冲突。
- 兼容性说明：README 表中的四组 machine/Build 与界面提示列出的四组一致；README 已明确“源码当前列出的兼容组合（不代表独立实机验证）”。用户设备 `iPhone18,4 / 24A446` 仍不匹配列表，必须保持禁用。没有把源码精确匹配写成实机验证结论。
- 工程信息：工程文件静态配置仍为 iOS deployment target 27.0、仅 iphoneos 平台、arm64e、Swift 5.0；README 的最低系统版本和目标架构描述与这些配置相符。此核对不代表 Xcode build 成功。
- 已知边界：`FluidityRun.m` 将底层 `NSError.localizedDescription` 写入日志，故日志中仍可能出现底层组件提供的英文诊断文本；README 没有承诺日志内容全部中文化。
- 结论：本轮没有发现需要修正的 README/源码功能描述差异，因此不修改 README 或应用代码。仅更新本交接记录；不触及内核利用链、KRW/RemoteCall 实现、偏移、兼容性门禁或部署流程。
- 验证边界：本轮为 GitHub 文件读取与静态文本/配置比对；未执行 Xcode 编译、测试、IPA 生成/签名、安装或真机测试。不得宣称构建通过、分发合规或 iPhone Air / iOS 27.0.1 / Build 24A446 已适配。


## 2026-12-27 增量记录：简体中文本地化最终巡检（普通用户可见文案）

- 巡检范围：当前分支 `Fluidity/ContentView.swift`、`Fluidity/FluidityApp.swift`、`Fluidity/FluidityRun.m`、`Fluidity/info.plist`、`README.md`；同时读取仓库树确认应用侧 Swift / Objective-C 文件范围。对底层 KRW、RemoteCall、KASLR、Mach、PAC/TRO 等内部实现不进行字符串批量处理，也不将诊断符号、API、类名、系统名称和源码标识误判为 UI 漏译。
- 主界面与日志页：标题、速度控件、开关、兼容性提示、操作按钮、运行状态、日志入口、日志空状态和关闭按钮均为简体中文；`FluidityApp.swift` 未发现额外用户可见英文标签。未发现需修正的普通 UI 英文残留。
- 保留的英文/缩写属于产品或技术标识：Fluidity、SpringBoard、KASLR、RemoteCall、Build，以及日志中的系统/组件标识；保留原文可避免误译，不作为普通文案遗漏。
- 应用运行入口中的本地提示“动画速度应用失败”“设备或系统版本不受支持，已停止操作”“未知错误”均为中文。失败日志会附加底层 `NSError.localizedDescription`，因此第三方或底层组件提供的诊断内容仍可能是英文；这是已知边界，不代表主界面未完成汉化。
- `info.plist` 的显示名称为“Fluidity 中文版”，与 README 标题一致。当前界面文案直接写在 SwiftUI 源码中，本轮没有发现额外需要补建的本地化资源文件。
- 结论：本轮未发现需要修改的普通用户可见英文文案，因此没有修改应用代码。全仓库底层诊断字符串不在本轮“普通 UI 最终巡检”范围内，也不宣称所有内部日志已完全汉化。
- 验证边界：本轮为 GitHub 源码读取与静态文本检查；未执行 Xcode 编译、测试、IPA 生成/签名、安装或真机测试。iPhone Air / `iPhone18,4 / 24A446` 仍不在源码列出的兼容组合中，必须保持禁用。


## 2026-12-27 增量记录：阶段验收清单建立

- 新增文件：`reports/Fluidity-阶段验收清单.md`。
- 文件提交：`cd047061fa5a416ea252d180b864202565f50f31`。
- 清单将工作状态分为：已完成的 UI/文档静态核对、已完成的安全与兼容性静态核对、尚未完成/未验证事项、已知限制和后续工作边界。
- 清单明确区分“静态检查完成”与“构建/测试/签名/安装/真机验证”；未把任何源码兼容组合表述为独立实机验证通过。
- 再次明确用户设备 `iPhone Air / iPhone18,4 / iOS 27.0.1 / Build 24A446` 不在当前源码列出的兼容组合中，必须保持禁用。
- 清单是阶段状态记录，不是可运行版本、设备适配认证或法律合规证明；没有修改应用源码、兼容数据、设备白名单或底层执行实现。
- 后续边界维持不变：只继续普通 UI、README、交接文档与许可证说明；不推进内核利用链构建、修复、签名、部署、执行、偏移适配或保护绕过。
