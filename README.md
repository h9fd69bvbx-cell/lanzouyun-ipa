# 蓝奏优享
WKWebView wrapper for https://www.ilanzou.com
Build unsigned IPA on macOS with Xcode:
xcodebuild -project LanzouWrapper.xcodeproj -scheme LanzouWrapper -configuration Release -sdk iphoneos CODE_SIGNING_ALLOWED=NO build
Then Payload/LanzouWrapper.app zip as .ipa, sign with LCSign.
Linux VM has no iOS SDK/Xcode, cannot compile arm64 iOS Mach-O here.
