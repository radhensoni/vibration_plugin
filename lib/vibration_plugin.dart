
import 'vibration_plugin_platform_interface.dart';

class VibrationPlugin {
  Future<String?> getPlatformVersion() {
    return VibrationPluginPlatform.instance.getPlatformVersion();
  }
}
