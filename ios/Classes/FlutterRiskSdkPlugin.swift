import Flutter
import UIKit
import Risk

public enum StatusCode: Int {
    case success
    case failed
}


public class FlutterRiskSdkPlugin: NSObject, FlutterPlugin {

  private var riskSDK: Risk!
    
  public static func register(with registrar: FlutterPluginRegistrar) {
    let channel = FlutterMethodChannel(name: "flutter_risk_sdk", binaryMessenger: registrar.messenger())
    let instance = FlutterRiskSdkPlugin()
    registrar.addMethodCallDelegate(instance, channel: channel)
  }

  public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    switch call.method {
    case "getPlatformVersion":
      result("iOS " + UIDevice.current.systemVersion)

    case "init":
        let args = call.arguments as? [String: Any];
        var publicKey = args?["publicKey"] as? String
        if(publicKey == nil){
            result(["code": 0, "message": "No public key"])
        }else{
            let environmentIndex = args!["environment"] as! Int
            let envList : [RiskEnvironment] = [RiskEnvironment.qa, RiskEnvironment.sandbox, RiskEnvironment.production]
            //debugPrint("key => \(publicKey!), environmentIndex => \(environmentIndex)")
            let config  = RiskConfig(publicKey: publicKey!, environment: envList[environmentIndex])
            self.riskSDK = Risk.init(config: config);
            if(self.riskSDK != nil){
                result(["code": 0, "message": "Init Success"])
            }else{
                result(["code": 1, "message": "Init Failed"])
            }
            
        }
        
    case "configure":
        self.riskSDK.configure { status in
            switch status{
            case .failure(let errorResponse):
                result(["code": 1, "message": errorResponse.localizedDescription])
            case .success():
                result(["code": 0])
            }
        }

    case "publishData":
        self.riskSDK.publishData { status in
            switch status{
            case .success(let response):
                result(["code": 0, "deviceSessionId": response.deviceSessionId])
                
            case .failure(let errorResponse):
                result(["code": 1, "message": errorResponse.localizedDescription])
            }
        }
    default:
      result(FlutterMethodNotImplemented)
    }
  }
}
