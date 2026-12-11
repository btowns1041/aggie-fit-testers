#!/usr/bin/env bash
# Aggie Fit: build the app with its demo data baked in.
# Used as the android_build / ios_build input; the workflow runs it inside the app folder:
#   bash "$GITHUB_WORKSPACE/scripts/aggie-fit/build.sh" android   (apk_path:     android/app/build/outputs/apk/release/app-release.apk)
#   bash "$GITHUB_WORKSPACE/scripts/aggie-fit/build.sh" ios       (ios_app_path: ios/build/Build/Products/Release-iphonesimulator/AggieFit.app)
# Same steps as scripts/build/{android,ios}.sh do for Expo, plus .env.local. A release build of
# Aggie Fit refuses to start without EXPO_PUBLIC_DATA_MODE, and Expo inlines EXPO_PUBLIC_ values
# from .env.local into the bundle. Demo mode uses sample students only: nothing here is secret.
set -euo pipefail
PLATFORM=${1:?android or ios}
npm ci || npm install
printf 'EXPO_PUBLIC_DATA_MODE=demo\n' > .env.local
export EXPO_PUBLIC_DATA_MODE=demo
CI=1 npx expo prebuild --platform "$PLATFORM" --no-install
case "$PLATFORM" in
  android)
    cd android && ./gradlew assembleRelease -PreactNativeArchitectures=x86_64 --build-cache ;;
  ios)
    cd ios && pod install
    xcodebuild -workspace AggieFit.xcworkspace -scheme AggieFit -configuration Release \
      -sdk iphonesimulator -destination 'generic/platform=iOS Simulator' -derivedDataPath build \
      EXCLUDED_ARCHS=x86_64 ONLY_ACTIVE_ARCH=YES CODE_SIGNING_ALLOWED=NO build ;;
  *) echo "Unknown platform $PLATFORM" >&2; exit 1 ;;
esac
