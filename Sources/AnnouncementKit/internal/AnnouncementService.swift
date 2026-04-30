import SwiftUI

public final class AnnouncementService {
    let ann: AnnouncementItem

    public init(ann: AnnouncementItem) {
        self.ann = ann
    }

    // let ann = AnnouncementItem(
    //     id: "1",
    //     title: "使用注意事項",
    //     message: """
    //     1. 測試版
    //     2. 後續更新
    //     3. 這個App的重點在「不要讓小朋友用中文學英文」，所以
    //         - 「Apple」不會是蘋果，而是🍎
    //         - 「Scissors」不會是剪刀，而是✂️
    //     """,
    //     version: 1
    // )

    private func readKey(for item: AnnouncementItem) -> String {
        "announcement.read.\(item.id).v\(item.version)"
    }
    func shouldShow() -> Bool {
        let key = readKey(for: ann)
        return UserDefaults.standard.bool(forKey: key) == false
    }
    func markAsRead() {
        let key = readKey(for: ann)
        UserDefaults.standard.set(true, forKey: key)
    }
}