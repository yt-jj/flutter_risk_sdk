import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_risk_sdk/flutter_risk_sdk.dart';
import 'package:flutter_risk_sdk/flutter_risk_sdk_platform_interface.dart';
import 'package:flutter_risk_sdk/flutter_risk_sdk_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockFlutterRiskSdkPlatform
    with MockPlatformInterfaceMixin
    implements FlutterRiskSdkPlatform {

  @override
  Future<String?> getPlatformVersion() => Future.value('42');

  @override
  Future<Map<String, dynamic>> configure() {
    // TODO: implement configure
    throw UnimplementedError();
  }

  @override
  Future<Map<String, dynamic>> init({required String publicKey, RiskEnvironment environment = RiskEnvironment.qa, bool framesMode = false}) {
    // TODO: implement init
    throw UnimplementedError();
  }

  @override
  Future<Map<String, dynamic>> publishData() {
    // TODO: implement publishData
    throw UnimplementedError();
  }
}

void main() {
  final FlutterRiskSdkPlatform initialPlatform = FlutterRiskSdkPlatform.instance;

  test('$MethodChannelFlutterRiskSdk is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelFlutterRiskSdk>());
  });

  test('getPlatformVersion', () async {
    FlutterRiskSdk flutterRiskSdkPlugin = FlutterRiskSdk();
    MockFlutterRiskSdkPlatform fakePlatform = MockFlutterRiskSdkPlatform();
    FlutterRiskSdkPlatform.instance = fakePlatform;

    //expect(await flutterRiskSdkPlugin.getPlatformVersion(), '42');
  });
}
