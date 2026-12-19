# ArtazzenMobile

A SwiftUI iOS 17+ client for the [Artazzen](https://artazzen.com) artwork gallery
and curation platform. Requires macOS and Xcode; Linux is not supported.

Open `ArtazzenMobile.xcodeproj`, choose the `ArtazzenMobile` scheme and an iPhone
or iPad simulator, then press Run. See [QUICKSTART.md](QUICKSTART.md) for device
signing, verification commands, and optional macOS 14+ Swift package support.

The app currently provides a static UI shell. Its API client targets the FastAPI
backend in the `ArtazzenDotCom` repository, but screens do not yet load or save
backend data. The API contract is documented in that repository.

The source package was extracted from `ArtazzenDotCom` on 2026-08-19.
