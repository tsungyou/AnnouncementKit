import Foundation

public struct AnnouncementItem: Identifiable, Sendable {
    public let id: String
    public let title: String
    public let message: String
    public let version: Int

    public init(id: String, title: String, message: String, version: Int) {
        self.id = id
        self.title = title
        self.message = message
        self.version = version
    }
}