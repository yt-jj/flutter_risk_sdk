import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'flutter_risk_sdk.dart';
import 'flutter_risk_sdk_method_channel.dart';

abstract class FlutterRiskSdkPlatform extends PlatformInterface {
  /// Constructs a FlutterRiskSdkPlatform.
  FlutterRiskSdkPlatform() : super(token: _token);

  static final Object _token = Object();

  static FlutterRiskSdkPlatform _instance = MethodChannelFlutterRiskSdk();

  /// The default instance of [FlutterRiskSdkPlatform] to use.
  ///
  /// Defaults to [MethodChannelFlutterRiskSdk].
  static FlutterRiskSdkPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [FlutterRiskSdkPlatform] when
  /// they register themselves.
  static set instance(FlutterRiskSdkPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }

  Future<RiskResult?> init({required String publicKey, RiskEnvironment environment = RiskEnvironment.qa, bool framesMode = false}){
    throw UnimplementedError('init() has not been implemented.');
  }

  Future<RiskResult?> configure(){
    throw UnimplementedError('configure() has not been implemented.');
  }

  Future<RiskResult?> publishData(){
    throw UnimplementedError('publishData() has not been implemented.');
  }
}
