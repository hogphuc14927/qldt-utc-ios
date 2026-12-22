import SwiftUI

struct ContentView: View {
    @StateObject private var state = WebViewState()
    @Environment(\.openURL) private var openURL

    var body: some View {
        VStack(spacing: 0) {
            if state.isLoading && state.progress < 1.0 {
                ProgressView(value: state.progress)
                    .progressViewStyle(.linear)
                    .tint(Color(red: 0.05, green: 0.25, blue: 0.55))
            }

            ZStack {
                WebView(state: state)

                if let errorMessage = state.errorMessage {
                    VStack(spacing: 16) {
                        Image(systemName: "wifi.slash")
                            .font(.system(size: 44))
                            .foregroundColor(.secondary)

                        Text("Không thể tải trang")
                            .font(.headline)

                        Text(errorMessage)
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 24)

                        Button(action: { state.reload() }) {
                            Label("Thử lại", systemImage: "arrow.clockwise")
                                .font(.body.weight(.semibold))
                                .padding(.horizontal, 20)
                                .padding(.vertical, 10)
                        }
                        .buttonStyle(.borderedProminent)
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(Color(.systemBackground))
                }
            }

            Divider()

            HStack {
                ToolbarButton(systemName: "chevron.left", disabled: !state.canGoBack) {
                    state.goBack()
                }
                Spacer()
                ToolbarButton(systemName: "chevron.right", disabled: !state.canGoForward) {
                    state.goForward()
                }
                Spacer()
                ToolbarButton(systemName: "house") {
                    state.goHome()
                }
                Spacer()
                ToolbarButton(systemName: "arrow.clockwise") {
                    state.reload()
                }
                Spacer()
                ToolbarButton(systemName: "safari") {
                    openURL(state.currentURL)
                }
            }
            .padding(.horizontal, 24)
            .padding(.vertical, 10)
            .background(Color(.secondarySystemBackground))
        }
    }
}

private struct ToolbarButton: View {
    let systemName: String
    var disabled: Bool = false
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Image(systemName: systemName)
                .font(.system(size: 18, weight: .medium))
                .frame(width: 36, height: 32)
        }
        .disabled(disabled)
        .foregroundColor(disabled ? .gray.opacity(0.4) : .accentColor)
    }
}
