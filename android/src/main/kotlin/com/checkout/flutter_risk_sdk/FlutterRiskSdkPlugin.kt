package com.checkout.flutter_risk_sdk

import android.content.Context
import androidx.annotation.NonNull

import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.common.MethodChannel.MethodCallHandler
import io.flutter.plugin.common.MethodChannel.Result
import com.checkout.risk.PublishDataResult
import com.checkout.risk.Risk
import com.checkout.risk.RiskConfig
import com.checkout.risk.RiskEnvironment
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.launch

/** FlutterRiskSdkPlugin */
class FlutterRiskSdkPlugin : FlutterPlugin, MethodCallHandler {
    /// The MethodChannel that will the communication between Flutter and native Android
    ///
    /// This local reference serves to register the plugin with the Flutter Engine and unregister it
    /// when the Flutter Engine is detached from the Activity
    private lateinit var channel: MethodChannel
    private lateinit var applicationContext: Context
    private var riskInstance: Risk? = null;

    override fun onAttachedToEngine(flutterPluginBinding: FlutterPlugin.FlutterPluginBinding) {
        channel = MethodChannel(flutterPluginBinding.binaryMessenger, "flutter_risk_sdk")
        channel.setMethodCallHandler(this)
        applicationContext = flutterPluginBinding.applicationContext;
    }

    override fun onMethodCall(call: MethodCall, result: Result) {
        if (call.method == "getPlatformVersion") {
            result.success("Android ${android.os.Build.VERSION.RELEASE}")
        } else if (call.method == "init") {
            val publicKey = call.argument<String>("publicKey")
            val environment = call.argument<Int>("environment") ?: 0
            val framesMode = call.argument<Boolean>("framesMode");
            val data: Map<String, Any>;
            if (publicKey != null) {
                val config = RiskConfig(publicKey, RiskEnvironment.values()[environment])
                CoroutineScope(Dispatchers.Main).launch {
                    riskInstance = Risk.getInstance(applicationContext, config);
                    riskInstance?.let {
                        val data: Map<String, Any> = mapOf(
                            "code" to 0
                        );
                        result.success(data)
                    }?:run{
                        val data: Map<String, Any> = mapOf(
                            "code" to 1,
                            "message" to "Failed"
                        );
                        result.success(data)
                    }
                }
            } else {
                val data: Map<String, Any> = mapOf(
                    "code" to 1,
                    "message" to "No pub key"
                );
                result.success(data);
            }

        } else if (call.method == "configure") {
            val code = if (riskInstance != null) 0 else 1;
            val data: Map<String, Any> = mapOf(
                "code" to code
            );
            result.success(data)
        } else if (call.method == "publishData") {
            CoroutineScope(Dispatchers.Main).launch {
                riskInstance?.publishData().let {
                    if(it is PublishDataResult.Success){
                        val data: Map<String, Any> = mapOf(
                            "code" to 0,
                            "deviceSessionId" to it.deviceSessionId
                        );
                        result.success(data)
                    }else{
                        val data: Map<String, Any> = mapOf(
                            "code" to 0,
                            "message" to "Failed",
                        );
                        result.success(data)
                    }
                }
            }
        } else {
            result.notImplemented()
        }
    }

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        channel.setMethodCallHandler(null)
    }
}
