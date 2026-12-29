# 3.0.0
- ❗ Breaking change: the SDK now requires Flutter 3.47 / Dart 3.13 or newer and supports Flutter 3.50. On an older Flutter, stay on 2.x until you are ready to upgrade.
- ❗ Breaking change: the SDK moved from `package:flutter/material.dart` to `material_ui`. If your app already uses `material_ui`, there is nothing to do, and the SDK no longer needs `MaterialUiCompatibilityBridge`. If it doesn't yet, add one localizations delegate (see "Using the SDK with `material_ui`" in Readme).
- Minimum platform versions follow Flutter 3.47: Android `minSdk 24`, iOS 15.0.
- No changes to the SDK's own API: classes, methods and parameters stay the same.

# 2.1.2
- Android: a new installation or a full `flutter pub upgrade` picks up `permission_handler` 13.x automatically, and it requires `compileSdk 37` (with 36 the Android build fails). Not ready for 37? Just add `permission_handler: ^12.0.0` to your app's `pubspec.yaml`.
- Readme: with Swift Package Manager, iOS permissions are taken from `Info.plist`; the `Podfile` macros are only needed for CocoaPods.
- Minimum versions in `pubspec.yaml` and Readme are now Flutter 3.27 and Dart 3.6. The SDK dependencies already require them, so nothing changes for existing integrations.
- Readme: replaced the removed `TabbyPresentationSnippet` with `TabbyProductPageSnippet`.
- No API changes.

# 2.1.1
- Added support for `permission_handler` 12.x and 13.x: the constraint is now `>=11.4.0 <14.0.0`.
- Android: if your app uses `permission_handler` 13.x, set `compileSdk` to 37.

# 2.1.0
- 🆕 New `TabbyWebView.showWebViewAsync(...)` — an awaitable way to open checkout: the SDK closes the sheet on the first result and the future resolves with `WebViewResult?` (`null` if the sheet was dismissed before checkout finished). No changes to the existing `showWebView` — current integrations keep working as is.

# 2.0.0
- ❗ Breaking change: `TabbySDK().setup(...)` is now `Future<void>` and must be awaited. Partners must update their integration (this is really an easy todo).
- 🆕 SDK now bootstraps sharded base URLs from `POST /api/v1/sdk/config` during `setup()`. Per-request hosts are resolved by `Currency` (e.g. `Currency.sar` is routed to KSA-resident endpoints) with a `default` fallback.
- New public types: `SdkConfig`, `SdkEndpoints`.
- Removed `TabbySDK().widgetsBaseUrl` getter (was currency-agnostic). Use `widgetsBaseUrlFor(Currency)` if you need direct access to the resolved widgets base URL.
- Removed `Environment.widgetsHost`; renamed `Environment.host` → `Environment.bootstrapApiBaseUrl` (used only for the bootstrap call).
- The bootstrap call is merchant-agnostic and does not include the partner `Authorization` header; subsequent calls (e.g. `createSession`) continue to send `Authorization: Bearer <apiKey>`.
- Hard-fail on bootstrap failure: `setup()` propagates `ServerException` for non-200 responses, `FormatException` for malformed payloads, and transport errors are passed through unchanged. No retry, no fallback to embedded URLs, no on-disk caching.
- 🐛 Fixed an iOS 26 crash (`EXC_BAD_ACCESS` in `flutter_inappwebview_ios`) reported on iPhone 17 / iOS 26.4.2 by removing the `flutter_inappwebview` dependency entirely. The "Learn more" page now opens in a full-screen modal sheet powered by `webview_flutter`, with RTL-aware close affordance for Arabic. No integration changes required.

# 1.11.0
- [Android] Resolved issue of user sometimes unable to attach files during the checkout

# 1.10.1
- Minor fix: removing `setOnConsoleMessage` as not needed

# 1.10.0
- Getting rid of deprecated `TabbyCheckoutSnippet`
- Getting rid of deprecated `TabbyPresentationSnippetNonStantard`
- ❗️ Breaking change: Getting rid of deprecated `TabbyPresentationSnippet`. Please use `TabbyProductPageSnippet` instead - it's an easy migration
- 🆕 Adding new web-view based dynamic `TabbyProductPageSnippet`
- Lowering code dependency on `flutter_inappwebview` package, using `webview_flutter` instead

# 1.9.0
- Updating example app to the latest Flutter version
- Migrating `TabbyWebView` from using `flutter_inappwebview` to more stable `webview_flutter`

# 1.8.1
- Fixed typo in package description

# 1.8.0
- `TabbyWebView` is now in charge of managing permissions requests asked by the web page. The `TabbyWebView` will ask for permissions only when needed
- ❗ Important: please refer to Readme.md and update your integration to handle the new `TabbyWebView` behavior
- Example app reworked to demonstrate the new `TabbyWebView` behavior 

# 1.7.0
- Added `SessionStatus`
- ❗ Important: The `TabbySession.status` can now be either `SessionStatus.rejected` or `SessionStatus.created`. Some customers may be rejected immediately after a session creation. You need to handle this scenario before opening `TabbyWebView`.
For reference, check the example implementation in `example/lib/pages/home_page.dart`, specifically the functions: `void openInAppBrowser() {...}` and `void openCheckOutPage() {...}`
- Added `TabbySDK.rejectionTextEn` and `TabbySDK.rejectionTextAr`

# 1.6.2

- `TabbyCheckoutSnippet` reworked to use png images

# 1.6.1

- `Environment.stage` removed from SDK internals

# 1.6.0

- ❗️Breaking change: update required fields for `TabbySDK().createSession(TabbyCheckoutPayload payload) {...}`
- flutter_inappwebview updated dependency

# 1.5.0

- No-breaking change built in widgets usage staticsics

# 1.4.2

- Fix TabbyPresentationSnippet not displaying updated price

# 1.4.1

- Fix Bahrain currency

# 1.4.0

- Removed credit_card_installments
- Removed monthly_billing

# 1.3.0

- Added TabbyCheckoutSnippet
- Added TabbyPresentationSnippetNonStantard

# 1.2.0

- Qatar supported, Egypt deprecated.

# 1.1.2

- Updated domains for checkout result pages

# 1.1.1

- Integration docs updated

# 1.1.0

- Added internal webview params for proper analytics

# 1.0.2

- Fixed WebView dependency

# 1.0.1

- Fixed optional params of Payment

# 1.0.0

- Webview
- Bottom Sheet page
