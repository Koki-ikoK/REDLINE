
import SwiftUI
import SwiftData

// 通知の設定を行うためのAppDelegate
class AppDelegate: NSObject, UIApplicationDelegate {
    func application(_ application: UIApplication,
                     didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey : Any]? = nil) -> Bool {
        // 💥 改善：通知デリゲートを明示的にセット
        UNUserNotificationCenter.current().delegate = NotificationManager.shared
        NotificationManager.shared.requestAuthorization()
        
        return true
    }
}

@main
struct REDLINEApp: App {
    // 💥 追加：AppDelegateをSwiftUIアプリに接続する
    @UIApplicationDelegateAdaptor(AppDelegate.self) var delegate
    
    var body: some Scene {
        WindowGroup {
            ContentView() // 👈 最初に表示する画面
        }
        .modelContainer(for: [WorkoutLog.self, WorkoutRoutine.self, CustomExercise.self])
    }
}
