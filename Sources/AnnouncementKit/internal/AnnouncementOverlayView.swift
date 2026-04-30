import SwiftUI

@available(iOS 16.0, macOS 12.0, *)
struct AnnouncementOverlayView: View {
    let item: AnnouncementItem
    let onClose: () -> Void
    var body: some View {
        ZStack {
            Color.black.opacity(0.35)
                .ignoresSafeArea()
            VStack(alignment: .leading, spacing: 16) {
                Text(item.title)
                    .font(.title3.bold())
                Text(item.message)
                    .font(.body)
                    .foregroundStyle(.secondary)
                Button("我知道了") {
                    onClose()
                }
                .buttonStyle(.borderedProminent)
                .frame(maxWidth: .infinity, alignment: .trailing)
            }
            .padding(20)
            .background(
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color.white)
            )
            .padding(.horizontal, 24)
        }
    }
}