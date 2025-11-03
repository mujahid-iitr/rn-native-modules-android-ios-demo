#import <React/RCTBridgeModule.h>
#import <React/RCTBridge.h>

@interface RCT_EXTERN_MODULE(AuthModule, NSObject)

RCT_EXTERN_METHOD(openLoginScreen)
RCT_EXTERN_METHOD(openSignupScreen)

@end
