import 'package:flutter_test/flutter_test.dart';
import 'package:vibration_plugin/vibration_plugin.dart';
import 'package:vibration_plugin/vibration_plugin_platform_interface.dart';
import 'package:vibration_plugin/vibration_plugin_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockVibrationPluginPlatform
    with MockPlatformInterfaceMixin
    implements VibrationPluginPlatform {

  @override
  Future<String?> getPlatformVersion() => Future.value('42');
}

void main() {
  final VibrationPluginPlatform initialPlatform = VibrationPluginPlatform.instance;

  test('$MethodChannelVibrationPlugin is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelVibrationPlugin>());
  });

  test('getPlatformVersion', () async {
    VibrationPlugin vibrationPlugin = VibrationPlugin();
    MockVibrationPluginPlatform fakePlatform = MockVibrationPluginPlatform();
    VibrationPluginPlatform.instance = fakePlatform;

    expect(await vibrationPlugin.getPlatformVersion(), '42');
  });
}
