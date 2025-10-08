
import 'flutter_risk_sdk_platform_interface.dart';

enum RiskEnvironment{
  qa,
  sandbox,
  production,
}

class FlutterRiskSdk {


  static Future<RiskResult?> init({required String publicKey, RiskEnvironment environment = RiskEnvironment.qa, bool framesMode = false}){
    return FlutterRiskSdkPlatform.instance.init(publicKey: publicKey, environment: environment, framesMode: framesMode);
  }

  static Future<RiskResult?> configure(){
    return FlutterRiskSdkPlatform.instance.configure();
  }

  ///deviceSessionId
  static Future<RiskResult?> publishData(){
    return FlutterRiskSdkPlatform.instance.publishData();
  }

}

const kRiskCodeSuccess = 0;
const kRiskCodeFailed = 1;
class RiskResult{
  final int code;
  String? message;
  String? deviceSessionId;
  RiskResult({required this.code,  this.message, this.deviceSessionId});
}
