import Combine
import Foundation
import WebKit

final class WebViewState: ObservableObject {
    static let homeURL = URL(string: "https://qldt.utc.edu.vn")!

    @Published var isLoading = false
    @Published var progress: Double = 0
    @Published var canGoBack = false
    @Published var canGoForward = false
    @Published var currentURL: URL = WebViewState.homeURL
    @Published var errorMessage: String?

    fileprivate weak var webView: WKWebView?

    func goBack() {
        webView?.goBack()
    }

    func goForward() {
        webView?.goForward()
    }

    func reload() {
        errorMessage = nil
        if webView?.url != nil {
            webView?.reload()
        } else {
            goHome()
        }
    }

    func goHome() {
        errorMessage = nil
        webView?.load(URLRequest(url: Self.homeURL))
    }
}
