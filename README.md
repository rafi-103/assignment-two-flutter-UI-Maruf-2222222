# Maruf's IUB Student Dashboard

A four-page Flutter UI assignment based on the supplied Figma reference.

## Student information used
- Name: Maruf
- IUB ID: 2222222
- Email: 2222222@iub.edu.bd
- Phone: 01639788256
- Department: Computer Science and Engineering
- Semester: 11th semester

## Features
- Four screens: Home, Tasks, Profile, Progress
- Required `PageView` and `PageController` bottom navigation
- Swipe and tap navigation stay synchronized
- Task search and completion toggles
- Add-task dialog
- Profile notification and dark-mode preferences
- Progress cards and course progress indicators

## Run locally

Install Flutter and Android Studio, then run:

```bash
flutter doctor
flutter pub get
flutter run
```

If you created a fresh Flutter project, replace its `lib/` directory and
`pubspec.yaml` with the versions in this package.

## Build APK

```bash
flutter build apk --release
```

APK output:
`build/app/outputs/flutter-apk/app-release.apk`

## GitHub repository naming
Use the assignment's required pattern, replacing the angle-bracket placeholders:

`assignment-two-flutter-UI-Maruf-2222222`

Make the repository **Public**. Do not upload the demo video to GitHub.
Upload the mobile screen recording separately to Google Classroom.

## Before submission
- Verify the student information.
- Run `flutter analyze` and fix any issues.
- Test all four tabs on an Android device/emulator.
- Record taps/swipes showing all four pages and interactive controls.
