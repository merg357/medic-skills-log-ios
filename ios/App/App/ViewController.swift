import UIKit
import Capacitor

/// Bridge view controller for Medic Skills Log. Registers the app-local
/// MedicBridgePlugin plugin before the page loads.
class ViewController: CAPBridgeViewController {
    override func capacitorDidLoad() {
        bridge?.registerPluginInstance(MedicBridgePlugin())
    }
}
