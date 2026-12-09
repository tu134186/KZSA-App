import ActivityKit

struct KZSAWidgetAttributes: ActivityAttributes {
    public struct ContentState: Codable, Hashable {
        var title: String
    }
    var name: String
}
