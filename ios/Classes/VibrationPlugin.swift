import Flutter
import UIKit
import AudioToolbox

public class SwiftVibrationPlugin: NSObject, FlutterPlugin {

    public static func register(with registrar: FlutterPluginRegistrar) {
        // Same channel name must match Dart and Android
        let channel = FlutterMethodChannel(
            name: "vibration_plugin",
            binaryMessenger: registrar.messenger()
        )
        let instance = SwiftVibrationPlugin()
        registrar.addMethodCallDelegate(instance, channel: channel)
    }

    public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
        switch call.method {
        case "vibrate":
            let args = call.arguments as? [String: Any]
            let duration = args?["duration"] as? Int ?? 500

            if duration <= 500 {
                // Short vibration — use system haptic
                AudioServicesPlaySystemSound(kSystemSoundID_Vibrate)
            } else {
                // Longer vibration — repeat haptic feedback
                let repeatCount = duration / 500
                for i in 0..<repeatCount {
                    DispatchQueue.main.asyncAfter(
                        deadline: .now() + Double(i) * 0.6
                    ) {
                        AudioServicesPlaySystemSound(kSystemSoundID_Vibrate)
                    }
                }
            }
            result(nil)

        default:
            result(FlutterMethodNotImplemented)
        }
    }
}

