import SwiftUI
import ActivityKit

@main
struct KZSAApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

struct ContentView: View {
    @State private var status: String = "未启动"

    var body: some View {
        VStack(spacing: 18) {
            Image(systemName: "eye.circle")
                .font(.system(size: 64))
                .foregroundColor(.red)
            Text("KZSA 宿主")
                .font(.title2).bold()
            Text("这个 App 只为灵动岛提供 Live Activity 能力，\n平时不用打开。")
                .font(.footnote)
                .multilineTextAlignment(.center)
                .foregroundColor(.secondary)
            Text(status)
                .font(.caption)
                .foregroundColor(.gray)
            Button("测试启动 Live Activity") {
                startTest()
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
    }

    private func startTest() {
        guard ActivityAuthorizationInfo().areActivitiesEnabled else {
            status = "系统未开启实时活动"
            return
        }
        let attrs = KZSAWidgetAttributes(name: "KZSA")
        let content = ActivityContent(
            state: KZSAWidgetAttributes.ContentState(title: "test"),
            staleDate: nil
        )
        do {
            _ = try Activity<KZSAWidgetAttributes>.request(
                attributes: attrs,
                content: content,
                pushType: nil
            )
            status = "已启动"
        } catch {
            status = "失败: \(error.localizedDescription)"
        }
    }
}