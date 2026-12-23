import SwiftUI
import SceneKit

struct GameView: View {
    @State private var yaw: Float = 0
    @State private var move: Float = 0
    @State private var side: Float = 0

    private let scene = ForestScene()

    var body: some View {
        ZStack {
            SceneView(
                scene: scene.scene,
                pointOfView: scene.playerCamera,
                options: [.rendersContinuously]
            )
            .ignoresSafeArea()
            .gesture(
                DragGesture(minimumDistance: 0)
                    .onChanged { value in
                        yaw = Float(value.translation.width) * 0.003
                        scene.look(horizontal: yaw)
                    }
                    .onEnded { _ in
                        yaw = 0
                    }
            )

            VStack {
                HStack {
                    Text("SURVIVAL: LOST WORLD")
                        .font(.system(size: 13, weight: .bold, design: .rounded))
                        .padding(10)
                        .background(.black.opacity(0.35), in: Capsule())
                    Spacer()
                    Text("ПРОТОТИП 0.1")
                        .font(.system(size: 11, weight: .medium))
                        .foregroundStyle(.white.opacity(0.75))
                        .padding(10)
                }
                Spacer()
                HStack(alignment: .bottom) {
                    VStack(spacing: 8) {
                        Button("▲") { scene.moveForward(0.7) }
                            .buttonStyle(ControlButtonStyle())
                        HStack(spacing: 8) {
                            Button("◀") { scene.moveSide(-0.5) }
                                .buttonStyle(ControlButtonStyle())
                            Button("▼") { scene.moveForward(-0.5) }
                                .buttonStyle(ControlButtonStyle())
                            Button("▶") { scene.moveSide(0.5) }
                                .buttonStyle(ControlButtonStyle())
                        }
                    }
                    Spacer()
                    Text("Проведи пальцем по экрану,\nчтобы осмотреться")
                        .font(.system(size: 11))
                        .multilineTextAlignment(.trailing)
                        .foregroundStyle(.white.opacity(0.8))
                        .padding(10)
                        .background(.black.opacity(0.3), in: RoundedRectangle(cornerRadius: 12))
                }
                .padding(.bottom, 28)
            }
            .padding(.horizontal, 18)
        }
    }
}

struct ControlButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.system(size: 20, weight: .bold))
            .frame(width: 48, height: 44)
            .background(.black.opacity(configuration.isPressed ? 0.65 : 0.4), in: RoundedRectangle(cornerRadius: 12))
            .overlay(RoundedRectangle(cornerRadius: 12).stroke(.white.opacity(0.35), lineWidth: 1))
    }
}