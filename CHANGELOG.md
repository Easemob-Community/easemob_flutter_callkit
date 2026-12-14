## 1.2.1

- iOS: Support `im_flutter_sdk ^5.1.0` with `EaseCallUIKit 5.1.0` (upstream manifest now uses `HyphenateChat_iOS` `from: "5.1.0"`), pinning `HyphenateChat_iOS` to `5.1.0` for clean SwiftPM resolution.

## 1.2.0

- iOS: Adopt Swift Package Manager; bundle `EaseCallUIKit 5.1.0` (tag) from `https://github.com/easemob/easemob-callkit-iOS` together with `HyphenateChat 5.0.0`. CocoaPods is no longer supported on iOS — the podspec has been removed.
- iOS: `initCallKit` now maps `callTimeout` to `CallKitConfig.ringTimeOut`.
- Breaking (iOS): remove CocoaPods integration. Apps consuming this plugin on iOS must build with Swift Package Manager support (Flutter 3.27+; enable with `flutter config --enable-swift-package-manager`).
- Note: use `im_flutter_sdk 5.0.0` (pins HyphenateChat 5.0.0). `im_flutter_sdk 5.1.0` pins HyphenateChat 5.1.0, which conflicts with EaseCallUIKit 5.1.0's HyphenateChat 5.0.0 requirement and cannot be resolved by SwiftPM.

## 1.1.2

- iOS: Add `onReceivedCall` callback event to notify the Flutter layer when an incoming call is received.
- Fix `onReceivedCall` `caller` field to `userId` in the event payload.
- README: Add notes on the differences between native Android/iOS CallKit end-call messages.

## 1.1.1

- Bump native CallKit dependencies to 4.23.0 (Android `chat-call-kit` and iOS `EaseCallUIKit`).

## 1.1.0

- **Breaking change**: Remove `setCurrentUserInfo` from Dart layer.
- Android: Add default `CallInfoProvider` that fetches user avatar and nickname from Hyphenate `EMUserInfoManager` automatically.
- iOS: Add default `CallUserProfileProvider` that fetches user avatar and nickname from Hyphenate `EMUserInfoManager` automatically.
- User and group profiles are now resolved natively without requiring Flutter to pass them explicitly.

## 1.0.1

- Remove hardcoded AppKey from example.

## 1.0.0

- Initial release.
- Support iOS CallKit via `EaseCallUIKit`.
- Support Android CallKit via `chat-call-kit`.
- Provide Dart APIs: `initIM`, `initCallKit`, `login`, `loginWithPassword`, `logout`, `startSingleCall`, `startGroupCall`.
- Provide call event stream: `onReceivedCall`, `onEndCallWithReason`, `onCallError`, `onRemoteUserJoined`, `onRemoteUserLeft`.
