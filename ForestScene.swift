import SceneKit
import UIKit

final class ForestScene {
    let scene = SCNScene()
    let playerCamera = SCNCamera()
    private let cameraNode = SCNNode()
    private var heading: Float = 0

    init() {
        buildWorld()
    }

    private func buildWorld() {
        scene.background.contents = UIColor(red: 0.48, green: 0.59, blue: 0.62, alpha: 1)
        scene.fogColor = UIColor(red: 0.58, green: 0.65, blue: 0.62, alpha: 1)
        scene.fogStartDistance = 18
        scene.fogEndDistance = 65

        let ground = SCNFloor()
        ground.reflectivity = 0
        let groundNode = SCNNode(geometry: ground)
        groundNode.geometry?.firstMaterial?.diffuse.contents = UIColor(red: 0.19, green: 0.24, blue: 0.16, alpha: 1)
        groundNode.position.y = -0.15
        scene.rootNode.addChildNode(groundNode)

        let ambient = SCNNode()
        let ambientLight = SCNLight()
        ambientLight.type = .ambient
        ambientLight.intensity = 500
        ambientLight.color = UIColor(white: 0.75, alpha: 1)
        ambient.light = ambientLight
        scene.rootNode.addChildNode(ambient)

        let sun = SCNNode()
        let sunLight = SCNLight()
        sunLight.type = .directional
        sunLight.intensity = 850
        sunLight.color = UIColor(red: 1, green: 0.91, blue: 0.76, alpha: 1)
        sun.light = sunLight
        sun.eulerAngles = SCNVector3(-0.9, 0.5, 0)
        scene.rootNode.addChildNode(sun)

        cameraNode.camera = playerCamera
        playerCamera.fieldOfView = 72
        cameraNode.position = SCNVector3(0, 1.65, 5)
        scene.rootNode.addChildNode(cameraNode)

        // A clearing with a loose ring of trees. Decorative geometry keeps the prototype light.
        for i in 0..<34 {
            let angle = Float(i) * 0.61
            let radius: Float = 9 + Float(i % 4) * 2.2
            let x = cos(angle) * radius
            let z = sin(angle) * radius
            addTree(at: SCNVector3(x, 0, z), scale: 0.8 + Float(i % 3) * 0.18)
        }

        for i in 0..<16 {
            let x = Float((i * 17) % 19) - 9
            let z = Float((i * 11) % 17) - 8
            addRock(at: SCNVector3(x, -0.05, z))
        }

        addCabin(at: SCNVector3(-5, 0, -13))
    }

    private func addTree(at position: SCNVector3, scale: Float) {
        let trunk = SCNCylinder(radius: 0.18 * CGFloat(scale), height: 2.7 * CGFloat(scale))
        trunk.firstMaterial?.diffuse.contents = UIColor(red: 0.25, green: 0.17, blue: 0.11, alpha: 1)
        let trunkNode = SCNNode(geometry: trunk)
        trunkNode.position = SCNVector3(position.x, 1.25 * scale, position.z)
        scene.rootNode.addChildNode(trunkNode)

        for layer in 0..<3 {
            let crown = SCNCone(topRadius: 0, bottomRadius: CGFloat(1.05 - Double(layer) * 0.18) * CGFloat(scale), height: CGFloat(2.0) * CGFloat(scale))
            crown.firstMaterial?.diffuse.contents = UIColor(red: 0.12, green: 0.23 + Double(layer) * 0.025, blue: 0.13, alpha: 1)
            let crownNode = SCNNode(geometry: crown)
            crownNode.position = SCNVector3(position.x, (2.5 + Float(layer) * 0.85) * scale, position.z)
            scene.rootNode.addChildNode(crownNode)
        }
    }

    private func addRock(at position: SCNVector3) {
        let rock = SCNSphere(radius: CGFloat.random(in: 0.16...0.42))
        rock.firstMaterial?.diffuse.contents = UIColor(red: 0.31, green: 0.32, blue: 0.29, alpha: 1)
        let node = SCNNode(geometry: rock)
        node.position = position
        node.scale = SCNVector3(1.4, 0.7, 1)
        scene.rootNode.addChildNode(node)
    }

    private func addCabin(at position: SCNVector3) {
        let body = SCNBox(width: 4.2, height: 2.5, length: 3.5, chamferRadius: 0.04)
        body.firstMaterial?.diffuse.contents = UIColor(red: 0.28, green: 0.20, blue: 0.13, alpha: 1)
        let bodyNode = SCNNode(geometry: body)
        bodyNode.position = SCNVector3(position.x, 1.25, position.z)
        scene.rootNode.addChildNode(bodyNode)

        let roof = SCNPyramid(width: 4.8, height: 1.5, length: 4.0)
        roof.firstMaterial?.diffuse.contents = UIColor(red: 0.16, green: 0.15, blue: 0.12, alpha: 1)
        let roofNode = SCNNode(geometry: roof)
        roofNode.position = SCNVector3(position.x, 3.1, position.z)
        scene.rootNode.addChildNode(roofNode)
    }

    func look(horizontal delta: Float) {
        heading = delta
        cameraNode.eulerAngles.y = heading
    }

    func moveForward(_ amount: Float) {
        let dx = sin(heading) * amount
        let dz = -cos(heading) * amount
        cameraNode.position.x += dx
        cameraNode.position.z += dz
    }

    func moveSide(_ amount: Float) {
        cameraNode.position.x += cos(heading) * amount
        cameraNode.position.z += sin(heading) * amount
    }
}