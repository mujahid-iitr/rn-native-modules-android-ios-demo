package com.anonymous.RNCourse

import android.content.Intent
import com.facebook.react.bridge.ReactApplicationContext
import com.facebook.react.bridge.ReactContextBaseJavaModule
import com.facebook.react.bridge.ReactMethod

class AuthModule(reactContext: ReactApplicationContext) : ReactContextBaseJavaModule(reactContext) {
    
    override fun getName(): String {
        return "AuthModule"
    }

    @ReactMethod
    fun openLoginScreen() {
        val activity = reactApplicationContext.currentActivity
        activity?.runOnUiThread {
            val intent = Intent(reactApplicationContext, LoginActivity::class.java)
            activity.startActivity(intent)
        }
    }

    @ReactMethod
    fun openSignupScreen() {
        val activity = reactApplicationContext.currentActivity
        activity?.runOnUiThread {
            val intent = Intent(reactApplicationContext, SignupActivity::class.java)
            activity.startActivity(intent)
        }
    }
}

