#!/usr/bin/env bash
set -euo pipefail

echo "Running iOS setup script..."

if ! command -v pod >/dev/null 2>&1; then
  echo "CocoaPods (pod) not found. Installing CocoaPods..."
  if command -v brew >/dev/null 2>&1; then
    echo "Using brew to install CocoaPods"
    brew install cocoapods
  else
    echo "Using gem to install CocoaPods (may require sudo)"
    gem install cocoapods --no-document
  fi
else
  echo "CocoaPods already installed"
fi

PROJECT_DIR="$(pwd)/ios/App"
if [ ! -d "$PROJECT_DIR" ]; then
  echo "iOS project not found at $PROJECT_DIR"
  echo "Run this script from the project root where capacitor.config.json is located"
  exit 1
fi

echo "Changing to iOS project directory: $PROJECT_DIR"
cd "$PROJECT_DIR"

echo "Running pod install --repo-update"
pod install --repo-update

echo "pod install completed. Open ios/App/App.xcworkspace in Xcode to build the app."
