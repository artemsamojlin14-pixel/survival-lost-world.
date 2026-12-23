import SwiftUI

@main
struct SURVIVAL_LOST_WORLDApp: App {
    var body: some Scene {
        WindowGroup {
            GameView()
                .preferredColorScheme(.dark)
        }
    }
}