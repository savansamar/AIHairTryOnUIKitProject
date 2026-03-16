
import UIKit
import ARKit

class ScanViewController: UIViewController {

    private var sceneView: ARSCNView!

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .black

        sceneView = ARSCNView(frame: view.frame)
        view.addSubview(sceneView)

        startFaceTracking()
    }

    func startFaceTracking() {

        guard ARFaceTrackingConfiguration.isSupported else {
            print("Face tracking not supported")
            return
        }

        let configuration = ARFaceTrackingConfiguration()
        sceneView.session.run(configuration)
    }
}
