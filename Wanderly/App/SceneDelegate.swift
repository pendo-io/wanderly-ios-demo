import UIKit
import Pendo

final class SceneDelegate: UIResponder, UIWindowSceneDelegate {
    var window: UIWindow?

    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        guard let windowScene = scene as? UIWindowScene else { return }
        let window = UIWindow(windowScene: windowScene)
        window.rootViewController = MainTabBarController(tripStore: TripStore())
        window.tintColor = Theme.Color.accent
        window.makeKeyAndVisible()
        self.window = window

        PendoManager.shared().setDebugMode(true)
        let options = PendoOptions()
        options.environmentName = "dev"
        PendoManager.shared().setup(Bundle.main.object(forInfoDictionaryKey: "PendoAppKey") as? String ?? "", with: options)

        PendoManager.shared().startSession(
            UIDevice.current.identifierForVendor?.uuidString ?? "",
            accountId: Bundle.main.bundleIdentifier ?? "",
            visitorData: [
                "name": "Wanderly Traveler"
            ],
            accountData: [
                "name": Bundle.main.object(forInfoDictionaryKey: "CFBundleDisplayName") as? String ?? "Wanderly"
            ]
        )
    }

    func scene(_ scene: UIScene, openURLContexts URLContexts: Set<UIOpenURLContext>) {
        if let url = URLContexts.first?.url, url.scheme?.range(of: "pendo") != nil {
            PendoManager.shared().initWith(url)
        }
    }
}
