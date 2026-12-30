import UIKit
import WebKit

@objc(AppDelegate)
class AppDelegate: UIResponder, UIApplicationDelegate, WKUIDelegate {
    var window: UIWindow?

    let bgColor = UIColor(red: 15/255.0, green: 23/255.0, blue: 42/255.0, alpha: 1.0) // #0f172a

    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        let window = UIWindow(frame: UIScreen.main.bounds)
        window.backgroundColor = bgColor
        window.tintColor = UIColor(red: 74/255.0, green: 222/255.0, blue: 128/255.0, alpha: 1.0)

        let config = WKWebViewConfiguration()
        config.allowsInlineMediaPlayback = true

        let webView = WKWebView(frame: window.bounds, configuration: config)
        webView.uiDelegate = self
        webView.isOpaque = false
        webView.backgroundColor = bgColor
        webView.scrollView.backgroundColor = bgColor
        webView.autoresizingMask = [.flexibleWidth, .flexibleHeight]

        let vc = UIViewController()
        vc.view.backgroundColor = bgColor
        vc.view.addSubview(webView)

        window.rootViewController = vc
        window.makeKeyAndVisible()
        self.window = window

        // 加载离线 index.html
        if let htmlURL = Bundle.main.url(forResource: "index", withExtension: "html") {
            webView.loadFileURL(htmlURL, allowingReadAccessTo: htmlURL.deletingLastPathComponent())
        }

        return true
    }

    // 让 JS 的 alert() 正常弹出
    func webView(_ webView: WKWebView, runJavaScriptAlertPanelWithMessage message: String, initiatedByFrame frame: WKFrameInfo, completionHandler: @escaping () -> Void) {
        let alert = UIAlertController(title: nil, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "好", style: .default) { _ in
            completionHandler()
        })
        window?.rootViewController?.present(alert, animated: true)
    }

    // 让 JS 的 confirm() 正常弹出
    func webView(_ webView: WKWebView, runJavaScriptConfirmPanelWithMessage message: String, initiatedByFrame frame: WKFrameInfo, completionHandler: @escaping (Bool) -> Void) {
        let alert = UIAlertController(title: nil, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "取消", style: .cancel) { _ in
            completionHandler(false)
        })
        alert.addAction(UIAlertAction(title: "确定", style: .default) { _ in
            completionHandler(true)
        })
        window?.rootViewController?.present(alert, animated: true)
    }
}

UIApplicationMain(CommandLine.argc, CommandLine.unsafeArgv, nil, NSStringFromClass(AppDelegate.self))
