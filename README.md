# AnnouncementKit

給 SwiftUI App 用的公告元件。  
你只要在根畫面加一個 modifier，就能在特定版本顯示公告，而且同一版本只顯示一次。

## 適用情境

- 新版上線時顯示「更新重點」
- 重要政策/功能調整提醒

## 需求

- iOS 16.0+
- Swift 5.9+
- Xcode 15+

## 安裝（SPM）

1. Xcode -> `File` -> `Add Package Dependencies`
2. 貼上你的 repo URL
3. 選擇 `AnnouncementKit` 並加入 App target

## 3 步開始使用



```swift
import AnnouncementKit
// 1) 建立公告內容
let announcement = AnnouncementItem(
    id: "release-note",
    title: "版本更新說明",
    message: "我們更新了首頁流程與部分體驗優化。",
    version: 1
)
// 2) 建立服務
let service = AnnouncementService(ann: announcement)

// 3) 掛在你的根畫面
RootView()
    .announcement(service: service)
```


## 顯示規則（你最需要知道的）

- 同一個 `id + version`：只顯示一次
- `version` 改變：會再次顯示
- 狀態儲存在 `UserDefaults`

## 什麼時候要改 `version`

- 公告內容變更，且希望舊用戶再看到一次時
- 例如 `version: 1` -> `version: 2`

## 常見問題

- **為什麼第一次不顯示？**  
  請確認 `.announcement(...)` 有掛在會 `onAppear` 的畫面，且不是同一 `id + version` 已讀狀態。

- **測試時想重看公告？**  
  把 `version` 數字改掉（例如 1 -> 2）最快；或清掉 App 的 `UserDefaults`。