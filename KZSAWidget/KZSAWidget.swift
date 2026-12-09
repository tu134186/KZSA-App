import WidgetKit
import SwiftUI
import ActivityKit

struct KZSAWidgetAttributes: ActivityAttributes {
    public struct ContentState: Codable, Hashable {
        var title: String
    }
    var name: String
}

@main
struct KZSAWidgetBundle: WidgetBundle {
    var body: some Widget {
        KZSALiveActivity()
    }
}

struct KZSALiveActivity: Widget {
    var body: some WidgetConfiguration {
        ActivityConfiguration(for: KZSAWidgetAttributes.self) { context in
            HStack {
                Text(context.attributes.name)
                    .font(.headline)
                Spacer()
                Text(context.state.title)
                    .font(.caption)
            }
            .padding()
        } dynamicIsland: { context in
            DynamicIsland {
                DynamicIslandExpandedRegion(.leading) {
                    Text("K").font(.caption)
                }
                DynamicIslandExpandedRegion(.trailing) {
                    Text("Z").font(.caption)
                }
                DynamicIslandExpandedRegion(.center) {
                    Text(context.attributes.name).font(.caption2)
                }
            } compactLeading: {
                Text("K").font(.caption2)
            } compactTrailing: {
                Text("Z").font(.caption2)
            } minimal: {
                Text("K").font(.caption2)
            }
        }
    }
}