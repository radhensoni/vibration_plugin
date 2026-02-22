import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'vibration_plugin_method_channel.dart';

abstract class VibrationPluginPlatform extends PlatformInterface {
  /// Constructs a VibrationPluginPlatform.
  VibrationPluginPlatform() : super(token: _token);

  static final Object _token = Object();

  static VibrationPluginPlatform _instance = MethodChannelVibrationPlugin();

  /// The default instance of [VibrationPluginPlatform] to use.
  ///
  /// Defaults to [MethodChannelVibrationPlugin].
  static VibrationPluginPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [VibrationPluginPlatform] when
  /// they register themselves.
  static set instance(VibrationPluginPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }
}
