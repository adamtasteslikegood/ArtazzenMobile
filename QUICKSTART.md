# Quickstart

ArtazzenMobile targets iOS 17+ and requires macOS with Xcode. The Swift package also
supports macOS 14+. Linux is not supported.

## Run on iPhone or iPad

1. Open `ArtazzenMobile.xcodeproj` in Xcode (rather than `Package.swift`).
2. Select the shared `ArtazzenMobile` scheme and an installed iPhone or iPad simulator.
3. Press Run (Command-R).

For a physical device, select your development team in the app target's Signing &
Capabilities settings, use a bundle identifier registered to your team, and select
your connected device. Simulator builds do not need a development team.

The Xcode project provides the app bundle, generated Info.plist, launch screen,
and hosted unit-test target. It compiles the existing Sources directory directly;
there is no duplicate copy of the app source. When adding source files, add them to
the appropriate Xcode target as well as the package directory.

The app currently displays a static UI shell. Backend configuration, loading,
saving, uploading, and AI generation are not wired up yet.

## Optional macOS package

Open `Package.swift`, select the package executable scheme and My Mac, then Run.
The package declares macOS 14 as its minimum version and uses AppKit for photo
previews. The iOS app project remains the primary entry point for iOS development.
A standard Swift Package executable does not provide an installable iOS app bundle.

## Verify a change

Install SwiftLint and swift-format (match the versions pinned in
`.github/workflows/ci.yml`), then run:

```sh
swiftlint lint --strict --config .swiftlint.yml
swift-format lint --recursive --strict --configuration .swift-format Sources Tests
xcodebuild -project ArtazzenMobile.xcodeproj -scheme ArtazzenMobile -destination 'platform=iOS Simulator,name=iPhone 15,OS=latest' test
xcodebuild -project ArtazzenMobile.xcodeproj -scheme ArtazzenMobile -destination 'generic/platform=iOS' CODE_SIGNING_ALLOWED=NO build
```

Replace the simulator name with one installed on your machine. The unsigned generic
iOS build checks compilation; running on a physical device requires signing.
