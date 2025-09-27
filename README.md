# Webmakers Desktop App

This is a minimal Electron desktop app that opens https://webmakers.in in a desktop window.

## Requirements
- Node.js 18+ (or compatible)
- npm

## Install and run
Open PowerShell in `c:\app` and run:

```powershell
npm install
npm start
```

This will download Electron and open the app window.

## Notes
- The app simply wraps the remote site. If you need offline assets or deeper integration, we can add that.

## Change the app icon

Place your square PNG icon at `build/icon.png` (recommended 1024x1024 or 512x512). Then convert it to ICO for Windows using ImageMagick:

```powershell
# requires ImageMagick's `magick` command
cd C:\app
npm run make-icon
```

That produces `build/icon.ico` which electron-builder will use when you run `npm run dist`.

If you don't have ImageMagick, you can use an online PNG-to-ICO converter and save the result to `build/icon.ico`.

## Android build (wrap the website into an Android app)

Prerequisites on your machine:
- Node.js and npm
- Java JDK 11+
- Android Studio with Android SDK and an Android emulator or device

Quick steps to create an Android APK using Capacitor:

```powershell
cd C:\app
npm install
# Initialize Capacitor (only first time)
npx cap init
# Copy web assets (www directory) into the native project
npx cap add android
# Open Android Studio to build the APK
npx cap open android
```

In Android Studio: Build -> Build Bundle(s) / APK(s) -> Build APK(s). Then install the generated APK on a device.

Note: I added a minimal `www/index.html` that redirects to `https://webmakers.in/`. If you prefer a progressive web app or offline support, we can adapt the web assets.

## iOS build (requirements and steps)

You can create an iOS app that wraps the website using Capacitor, but building for iOS requires a Mac with Xcode (or a macOS CI runner). Below are the exact steps and notes.

Prerequisites (on a Mac):
- macOS with Xcode installed (latest Xcode recommended)
- CocoaPods (install with `sudo gem install cocoapods` or `brew install cocoapods`)
- Node.js and npm
- An Apple Developer account (for device testing and App Store distribution)

High-level steps to build an iOS app locally

1. From your project folder on a Mac, install dependencies:

```bash
cd /path/to/app
npm install
```

2. Make sure your `www` folder contains the web assets (we already have `www/index.html` pointing to the site). Then add the iOS platform:

```bash
npx cap add ios
npx cap sync ios
```

3. Open the Xcode workspace that Capacitor created:

```bash
npx cap open ios
```

4. In Xcode:
- Select the `App` target (usually `App`) and a connected device or simulator.
- In Signing & Capabilities, set your Team (Apple Developer account) and provisioning profile.
- Build & Run (Cmd+R) to install on a device.

5. To prepare an App Store build, Archive (Product → Archive), then distribute to App Store Connect (TestFlight) from Xcode. You must have an App Store Connect record for the app bundle identifier.

Notes on signing and provisioning
- You need a provisioning profile and a signing certificate for release builds. Xcode can manage signing automatically if you allow it, or you can use manual provisioning.
- For CI builds (e.g., GitHub Actions), you'll store signing keys and provisioning profiles as encrypted secrets and use Fastlane or the Apple Developer API to sign and upload.

Icons, splash screen, and app resources
- Capacitor copies the `www` assets into the native project, but iOS uses an asset catalog for app icons and launch images. To set a proper icon/splash:
	- Create iOS icon assets (all required sizes) and add them in Xcode's Assets.xcassets for the App target.
	- For a quick test you can set a single 1024x1024 PNG in Xcode's asset catalog and Xcode will generate needed sizes.

Testing on other devices / TestFlight
- Use TestFlight via App Store Connect to distribute test builds to external testers.
- For internal testing you can add testers in App Store Connect or install directly via USB/adb-like tools.

CI / Automated builds
- If you want to automate building iOS binaries, use a macOS CI runner (GitHub Actions `macos-latest`, Bitrise, or similar). Typical steps:
	- Checkout repo, npm install, build web assets, npx cap sync ios
	- Use Fastlane or xcodebuild to archive and export the IPA
	- Upload to App Store Connect or create a release artifact

### Generating base64 secrets for GitHub Actions

The iOS GitHub Action we added expects the following secrets:
- `APPLE_CERT_P12` — the base64 of your `.p12` code signing certificate
- `APPLE_CERT_PASSWORD` — password for the `.p12` file
- `PROVISIONING_PROFILE` — the base64 of your `.mobileprovision` provisioning profile
- `TEAM_ID` — your Apple Developer Team ID

Use the helper scripts in `scripts/` to make this easy.

On Windows (PowerShell):

```powershell
cd C:\app\scripts
.\encode-secrets.ps1 -FilePath 'C:\path\to\cert.p12' > ..\cert.p12.base64
.\encode-secrets.ps1 -FilePath 'C:\path\to\profile.mobileprovision' > ..\profile.base64
# Open the files and copy the contents into the corresponding GitHub secrets
```

On macOS / Linux:

```bash
cd /path/to/app
./scripts/encode-secrets.sh /path/to/cert.p12 > cert.p12.base64
./scripts/encode-secrets.sh /path/to/profile.mobileprovision > profile.base64
# Paste the file contents into the GitHub secrets fields
```

After creating the base64 files, in your GitHub repository go to Settings → Secrets and variables → Actions and create the secrets named above. Then run the workflow from the Actions tab.

Limitations
- I cannot build or sign iOS binaries from this Windows environment. I can, however, help you add Fastlane, create CI workflows, or prepare Xcode-ready assets and config files. If you give access to a macOS runner (or run the commands locally), I can guide you through the process and troubleshoot any issues.

If you'd like, I can:
- Add a sample Fastlane setup to this repo (you'll need to provide Apple credentials or App Store Connect API keys).
- Create a GitHub Actions workflow that builds the web assets and runs `npx cap sync ios` and `xcodebuild` on macOS (you'll still need to supply signing secrets).
- Walk you step-by-step while you run the Xcode commands locally and fix any issues that occur.
