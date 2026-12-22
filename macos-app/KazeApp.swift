import AppKit
import WebKit

// Custom WKWebView that suppresses default Safari right-click menus so Right-Click Parry feels 100% native!
final class KazeWebView: WKWebView {
    override func willOpenMenu(_ menu: NSMenu, with event: NSEvent) {
        menu.removeAllItems()
    }
}

final class KazeAppDelegate: NSObject, NSApplicationDelegate, WKNavigationDelegate, NSWindowDelegate {
    private var window: NSWindow!
    private var webView: KazeWebView!

    func applicationDidFinishLaunching(_ notification: Notification) {
        setupMenus()
        setupWindow()
        loadGame()
        NSApp.activate(ignoringOtherApps: true)
    }

    func applicationShouldTerminateAfterLastWindowClosed(_ sender: NSApplication) -> Bool {
        return true
    }

    private func setupWindow() {
        let screenFrame = NSScreen.main?.visibleFrame ?? NSRect(x: 0, y: 0, width: 1440, height: 900)
        let targetW = min(1440, floor(screenFrame.width * 0.90))
        let targetH = min(900, floor(screenFrame.height * 0.88))
        let originX = screenFrame.origin.x + (screenFrame.width - targetW) * 0.5
        let originY = screenFrame.origin.y + (screenFrame.height - targetH) * 0.5

        let style: NSWindow.StyleMask = [.titled, .closable, .miniaturizable, .resizable, .fullSizeContentView]
        window = NSWindow(
            contentRect: NSRect(x: originX, y: originY, width: targetW, height: targetH),
            styleMask: style,
            backing: .buffered,
            defer: false
        )
        window.title = "風 KAZE — Blade of the Autumn Bridge"
        window.titleVisibility = .hidden
        window.titlebarAppearsTransparent = true
        window.isMovableByWindowBackground = false
        window.minSize = NSSize(width: 960, height: 600)
        window.backgroundColor = NSColor(red: 0.08, green: 0.07, blue: 0.06, alpha: 1.0)
        window.appearance = NSAppearance(named: .darkAqua)
        window.collectionBehavior = [.fullScreenPrimary]
        window.delegate = self

        let config = WKWebViewConfiguration()
        config.mediaTypesRequiringUserActionForPlayback = []
        config.preferences.setValue(true, forKey: "allowFileAccessFromFileURLs")

        webView = KazeWebView(frame: window.contentView!.bounds, configuration: config)
        webView.autoresizingMask = [.width, .height]
        webView.navigationDelegate = self
        webView.setValue(false, forKey: "drawsBackground")

        window.contentView?.addSubview(webView)
        window.makeKeyAndOrderFront(nil)
    }

    private func loadGame() {
        guard let htmlURL = Bundle.main.url(forResource: "kaze", withExtension: "html") else {
            let alert = NSAlert()
            alert.messageText = "Missing Game Resource"
            alert.informativeText = "Could not locate kaze.html inside KAZE.app/Contents/Resources/."
            alert.runModal()
            NSApp.terminate(nil)
            return
        }
        webView.loadFileURL(htmlURL, allowingReadAccessTo: htmlURL.deletingLastPathComponent())
    }

    func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
        window.makeFirstResponder(webView)
    }

    // MARK: - Native macOS Menu Bar
    private func setupMenus() {
        let mainMenu = NSMenu()

        // App Menu
        let appItem = NSMenuItem()
        let appMenu = NSMenu()
        appMenu.addItem(withTitle: "About KAZE", action: #selector(showAbout), keyEquivalent: "")
        appMenu.addItem(.separator())
        appMenu.addItem(withTitle: "Hide KAZE", action: #selector(NSApplication.hide(_:)), keyEquivalent: "h")
        appMenu.addItem(.separator())
        appMenu.addItem(withTitle: "Quit KAZE", action: #selector(NSApplication.terminate(_:)), keyEquivalent: "q")
        appItem.submenu = appMenu
        mainMenu.addItem(appItem)

        // Game Menu
        let gameItem = NSMenuItem()
        let gameMenu = NSMenu(title: "Game")
        gameMenu.addItem(withTitle: "Return to Title / Reload", action: #selector(reloadGame), keyEquivalent: "r")
        gameMenu.addItem(withTitle: "Toggle Sound", action: #selector(toggleSound), keyEquivalent: "m")
        gameItem.submenu = gameMenu
        mainMenu.addItem(gameItem)

        // View Menu
        let viewItem = NSMenuItem()
        let viewMenu = NSMenu(title: "View")
        let fsItem = NSMenuItem(title: "Toggle Full Screen", action: #selector(NSWindow.toggleFullScreen(_:)), keyEquivalent: "f")
        fsItem.keyEquivalentModifierMask = [.control, .command]
        viewMenu.addItem(fsItem)
        viewItem.submenu = viewMenu
        mainMenu.addItem(viewItem)

        // Window Menu
        let winItem = NSMenuItem()
        let winMenu = NSMenu(title: "Window")
        winMenu.addItem(withTitle: "Minimize", action: #selector(NSWindow.performMiniaturize(_:)), keyEquivalent: "m")
        winMenu.items.last?.keyEquivalentModifierMask = [.command, .option]
        winMenu.addItem(withTitle: "Close", action: #selector(NSWindow.performClose(_:)), keyEquivalent: "w")
        winItem.submenu = winMenu
        mainMenu.addItem(winItem)

        NSApp.mainMenu = mainMenu
    }

    @objc private func reloadGame() {
        loadGame()
    }

    @objc private func toggleSound() {
        webView.evaluateJavaScript("document.getElementById('audioBtn')?.click();", completionHandler: nil)
    }

    @objc private func showAbout() {
        let alert = NSAlert()
        alert.messageText = "風 KAZE — Blade of the Autumn Bridge"
        alert.informativeText = "Ukiyo-e Ink-Wash Samurai Action Game.\nStandalone macOS Native Bundle."
        alert.alertStyle = .informational
        alert.runModal()
    }
}

let app = NSApplication.shared
app.setActivationPolicy(.regular)
let delegate = KazeAppDelegate()
app.delegate = delegate
app.run()
