import SwiftUI

@available(iOS 16.0, macOS 12.0, *)
struct AnnouncementModifier: ViewModifier {
    let service: AnnouncementService
    @State private var show = false

    func body(content: Content) -> some View {
        content
            .overlay {
                if show {
                    AnnouncementOverlayView(item: service.ann) {
                        service.markAsRead()
                        show = false
                    }
                    .zIndex(999)
                }
            }
            .onAppear {
                show = service.shouldShow()
            }
    }
}

@available(iOS 16.0, macOS 12.0, *)
public extension View {
    func announcement(service: AnnouncementService) -> some View {
        modifier(AnnouncementModifier(service: service))
    }
}