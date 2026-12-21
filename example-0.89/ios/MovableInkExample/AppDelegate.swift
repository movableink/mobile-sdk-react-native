import UIKit
#if canImport(RNNotifications)
import RNNotifications
#endif

@main
class AppDelegate: UIResponder, UIApplicationDelegate {
  func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]? = nil
  ) -> Bool {
    // Start monitoring notifications
    RNNotifications.startMonitorNotifications()

    return true
  }

  // Handle remote notification registration success
  func application(
    _ application: UIApplication,
    didRegisterForRemoteNotificationsWithDeviceToken deviceToken: Data
  ) {
    print("Device Token: \(deviceToken)")
    RNNotifications.didRegisterForRemoteNotifications(withDeviceToken: deviceToken)
  }

  // Handle remote notification registration failure
  func application(
    _ application: UIApplication,
    didFailToRegisterForRemoteNotificationsWithError error: Error
  ) {
    RNNotifications.didFailToRegisterForRemoteNotificationsWithError(error)
  }

  // Handle remote notification received
  func application(
    _ application: UIApplication,
    didReceiveRemoteNotification userInfo: [AnyHashable : Any],
    fetchCompletionHandler completionHandler: @escaping (UIBackgroundFetchResult) -> Void
  ) {
    RNNotifications.didReceiveBackgroundNotification(userInfo, withCompletionHandler: completionHandler)
  }
}
