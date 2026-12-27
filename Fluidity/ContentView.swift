import SwiftUI
import UIKit

struct ContentView: View {
    private enum Phase: Int {
        case idle = 0
        case kaslr = 1
        case exploit = 2
        case find = 3
        case remote = 4        // 正在应用设置…（1/3）
        case done = 5
        case failed = 6
        case remote2 = 7       // 正在应用设置…（2/3）
        case remote3 = 8       // 正在应用设置…（3/3）
    }

    @AppStorage("animEnabled") private var enabled = true
    @AppStorage("animOpenSpeed") private var openSpeed = 0.70
    @AppStorage("animCloseSpeed") private var closeSpeed = 0.70
    @AppStorage("animSyncHome") private var syncHome = true
    @State private var phase: Phase = .idle
    @State private var autoRunsRemaining = 0
    @State private var supported = FluidityIsSupportedDevice()
    @State private var showLog = false

    private var isRunning: Bool {
        phase != .idle && phase != .done && phase != .failed
    }

    private var progressTitle: String {
        switch phase {
        case .kaslr:
            return "正在处理 KASLR…"
        case .exploit:
            return "正在运行漏洞利用程序…"
        case .find:
            return "正在查找 SpringBoard…"
        case .remote, .remote2:
            return "正在应用设置…"
        case .remote3:
            return "即将完成…"
        default:
            return ""
        }
    }

    private var actionButtonTitle: String {
        if isRunning { return progressTitle }
        if phase == .failed { return "重试" }
        if phase == .done { return "再次应用" }
        return "应用到 SpringBoard"
    }

    private var statusText: String {
        switch phase {
        case .idle:
            return "就绪。"
        case .failed:
            return "操作失败。如果重试仍然无效，请重启设备。"
        case .done:
            return "已应用。无需重启即可修改数值并再次应用。"
        default:
            return progressTitle
        }
    }

    var body: some View {
        Form {
            Section {
                HStack(spacing: 14) {
                    ZStack {
                        RoundedRectangle(cornerRadius: 14, style: .continuous)
                            .fill(
                                LinearGradient(
                                    colors: [.cyan, .blue],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                        Image(systemName: "drop.fill")
                            .font(.system(size: 25, weight: .semibold))
                            .foregroundStyle(.white)
                    }
                    .frame(width: 52, height: 52)

                    VStack(alignment: .leading, spacing: 2) {
                        Text("Fluidity")
                            .font(.title2.weight(.bold))
                        Text("实时调整 SpringBoard 动画速度")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                }
                .padding(.vertical, 2)
            }

            if !supported {
                Section {
                    Label("设备或系统版本暂不受支持", systemImage: "exclamationmark.triangle.fill")
                        .foregroundStyle(.orange)
                    Text("当前已验证的组合：iPhone19,4 / 24A94425、iPhone19,2 / 24A446、iPhone18,1 / 24B156，以及 iPhone18,4（iPhone Air）/ 24B156。你的设备为 iPhone18,4 / 24A446，尚未列入已验证范围。为避免系统不稳定，已禁用应用操作。")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                } header: {
                    Text("兼容性")
                }
            }

            Section {
                Toggle("启用动画调整", isOn: $enabled)
                    .disabled(isRunning)

                speedSlider(title: "App 打开动画速度", value: $openSpeed)

                speedSlider(title: "App 关闭动画速度", value: $closeSpeed)

                Toggle("同步主屏幕与墙纸动画", isOn: $syncHome)
                    .disabled(isRunning || !enabled)
            } header: {
                Text("App 动画速度")
            } footer: {
                Text("1.00x 为系统默认速度。数值越低，App 打开和关闭动画越慢、更柔和；数值越高，动画越快。设置会自动保存。")
            }

            Section {
                Button(action: runAnimationSpeed) {
                    HStack(spacing: 8) {
                        if isRunning {
                            ProgressView()
                                .controlSize(.small)
                                .tint(.white)
                        }
                        Text(actionButtonTitle)
                            .fontWeight(.semibold)
                    }
                    .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                .controlSize(.large)
                .disabled(isRunning || !supported)
            } footer: {
                Text("通过 RemoteCall 实时应用到 SpringBoard，无需重新启动 SpringBoard。Fluidity 保持打开时可以再次应用；如果后续应用失败，请重启设备后再试。")
            }

            if phase != .idle {
                Section("运行状态") {
                    HStack(spacing: 8) {
                        if phase == .failed {
                            Image(systemName: "xmark.circle.fill")
                                .foregroundStyle(.red)
                        } else if phase == .done {
                            Image(systemName: "checkmark.circle.fill")
                                .foregroundStyle(.green)
                        } else {
                            ProgressView()
                                .controlSize(.small)
                        }
                        Text(statusText)
                            .foregroundStyle(phase == .failed ? .red : .primary)
                    }
                    Button {
                        showLog = true
                    } label: {
                        Label("查看日志", systemImage: "doc.text.magnifyingglass")
                    }
                }
            }
        }
        .navigationTitle("Fluidity")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            supported = FluidityIsSupportedDevice()
            applyArgumentOverrides()
            if CommandLine.arguments.contains("--auto-run") {
                // Give the first frame a moment to render before starting.
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                    runAnimationSpeed()
                }
            }
        }
        .sheet(isPresented: $showLog) {
            LogView()
        }
    }

    private func speedSlider(title: String, value: Binding<Double>) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack {
                Text(title)
                Spacer()
                Text(String(format: "%.2fx", value.wrappedValue))
                    .monospacedDigit()
                    .foregroundStyle(.secondary)
            }
            Slider(value: value, in: 0.25...2.0, step: 0.05)
                .disabled(isRunning || !enabled)
        }
    }

    private func applyArgumentOverrides() {
        let arguments = CommandLine.arguments
        func value(after prefix: String) -> String? {
            for argument in arguments where argument.hasPrefix(prefix) {
                return String(argument.dropFirst(prefix.count))
            }
            return nil
        }
        if let text = value(after: "--anim-enabled=") {
            enabled = (text as NSString).boolValue
        }
        if let text = value(after: "--anim-open="), let parsed = Double(text) {
            openSpeed = min(max(parsed, 0.15), 3.0)
        }
        if let text = value(after: "--anim-close="), let parsed = Double(text) {
            closeSpeed = min(max(parsed, 0.15), 3.0)
        }
        if let text = value(after: "--anim-sync=") {
            syncHome = (text as NSString).boolValue
        }
        if let text = value(after: "--anim-runs="), let parsed = Int(text), parsed > 0 {
            autoRunsRemaining = parsed - 1
        }
    }

    private func finishPhase(_ newPhase: FluidityPhase) {
        guard let mapped = Phase(rawValue: Int(newPhase.rawValue)) else { return }
        phase = mapped
        if mapped == .failed {
            UIApplication.shared.isIdleTimerDisabled = false
        } else if mapped == .done {
            UIApplication.shared.isIdleTimerDisabled = false
            if autoRunsRemaining > 0 {
                autoRunsRemaining -= 1
                DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                    runAnimationSpeed()
                }
            }
        }
    }

    private func runAnimationSpeed() {
        guard !isRunning, supported else { return }
        phase = .kaslr
        showLog = false
        UIApplication.shared.isIdleTimerDisabled = true
        FluidityApplyAnimationSpeed(enabled, openSpeed, closeSpeed, syncHome) { newPhase in
            DispatchQueue.main.async {
                self.finishPhase(newPhase)
            }
        }
    }
}

private struct LogView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var logText = ""

    var body: some View {
        NavigationStack {
            Group {
                if logText.isEmpty {
                    ContentUnavailableView(
                        "暂无日志",
                        systemImage: "doc.text",
                        description: Text("执行一次应用操作后会生成日志。")
                    )
                } else {
                    ScrollView {
                        Text(logText)
                            .font(.system(.caption, design: .monospaced))
                            .textSelection(.enabled)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding()
                    }
                }
            }
            .navigationTitle("Fluidity 日志")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("完成") {
                        dismiss()
                    }
                }
            }
            .onAppear(perform: loadLog)
        }
    }

    private func loadLog() {
        let url = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
            .appendingPathComponent("Fluidity.log")
        logText = (try? String(contentsOf: url, encoding: .utf8)) ?? ""
    }
}
