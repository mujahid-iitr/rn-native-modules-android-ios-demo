import Foundation
import UIKit

@objc(AuthModule)
class AuthModule: NSObject {
    
    @objc
    static func requiresMainQueueSetup() -> Bool {
        return true
    }
    
    @objc
    func openLoginScreen() {
        DispatchQueue.main.async {
            var rootViewController: UIViewController?
            
            if #available(iOS 13.0, *) {
                if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene {
                    rootViewController = windowScene.windows.first?.rootViewController
                }
            } else {
                rootViewController = UIApplication.shared.keyWindow?.rootViewController
            }
            
            // Fallback: try to get from delegate
            if rootViewController == nil {
                if let delegate = UIApplication.shared.delegate as? UIResponder,
                   let window = delegate.value(forKey: "window") as? UIWindow {
                    rootViewController = window.rootViewController
                }
            }
            
            guard let topViewController = rootViewController else {
                print("AuthModule: Could not find root view controller")
                return
            }
            
            let loginVC = LoginViewController()
            let navController = UINavigationController(rootViewController: loginVC)
            topViewController.present(navController, animated: true, completion: nil)
        }
    }
    
    @objc
    func openSignupScreen() {
        DispatchQueue.main.async {
            var rootViewController: UIViewController?
            
            if #available(iOS 13.0, *) {
                if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene {
                    rootViewController = windowScene.windows.first?.rootViewController
                }
            } else {
                rootViewController = UIApplication.shared.keyWindow?.rootViewController
            }
            
            // Fallback: try to get from delegate
            if rootViewController == nil {
                if let delegate = UIApplication.shared.delegate as? UIResponder,
                   let window = delegate.value(forKey: "window") as? UIWindow {
                    rootViewController = window.rootViewController
                }
            }
            
            guard let topViewController = rootViewController else {
                print("AuthModule: Could not find root view controller")
                return
            }
            
            let signupVC = SignupViewController()
            let navController = UINavigationController(rootViewController: signupVC)
            topViewController.present(navController, animated: true, completion: nil)
        }
    }
}
