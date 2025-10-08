import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'flutter_risk_sdk.dart';
import 'flutter_risk_sdk_platform_interface.dart';

/// An implementation of [FlutterRiskSdkPlatform] that uses method channels.
class MethodChannelFlutterRiskSdk extends FlutterRiskSdkPlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('flutter_risk_sdk');

  @override
  Future<String?> getPlatformVersion() async {
    final version = await methodChannel.invokeMethod<String>('getPlatformVersion');
    return version;
  }

  @override
  Future<RiskResult?> init(
      {required String publicKey, RiskEnvironment environment = RiskEnvironment.qa, bool framesMode = false}) async {
    final resp = await methodChannel.invokeMapMethod<String, dynamic>('init', {
      'publicKey': publicKey,
      'environment': environment.index,
      'framesMode': framesMode,
    });
    if(resp != null){
      return RiskResult(code: resp['code'], message: resp['message']);
    }
    return null;
  }

  @override
  Future<RiskResult?> configure() async {
    final resp = await methodChannel.invokeMapMethod<String, dynamic>('configure');
    if(resp != null){
      return RiskResult(code: resp['code'], message: resp['message']);
    }
    return null;
  }

  @override
  Future<RiskResult?> publishData() async {
    final resp = await methodChannel.invokeMapMethod<String, dynamic>('publishData');
    if(resp != null){
      return RiskResult(code: resp['code'], message: resp['message'], deviceSessionId: resp['deviceSessionId']);
    }
    return null;
  }
}
