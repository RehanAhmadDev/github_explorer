# GitHub Explorer

[![Flutter tests](https://github.com/RehanAhmadDev/github_explorer/actions/workflows/flutter-tests.yml/badge.svg)](https://github.com/RehanAhmadDev/github_explorer/actions/workflows/flutter-tests.yml)

**Developer search** &nbsp; / &nbsp; Flutter · Provider · HTTP

Search for a GitHub username, browse public repositories and open repository details.

<img src="./docs/workflow.svg" width="640" alt="Searching a GitHub username to find repositories">

*Illustrated workflow with sample data.*

## Code walkthrough

**How does the app handle repositories without a description or language?**

1. [Request GitHub data](lib/services/api_service.dart)
2. [Map nullable response fields](lib/models/repository.dart)
3. [Inspect loading and error state](lib/viewmodels/github_provider.dart)

## Run locally

Use a Flutter SDK with Dart 3.11 or a compatible later 3.x release. Connect an Android device or start an emulator. Live searches need internet access and are subject to GitHub API rate limits.

```sh
git clone https://github.com/RehanAhmadDev/github_explorer.git
cd github_explorer
flutter pub get
flutter run
```

## Verification

The parsing tests cover missing metadata, repository links and star counts. In the app, search for `RehanAhmadDev`, open a repository and compare its destination with the original GitHub URL.

[Read the test cases](test/widget_test.dart)

```sh
flutter test test/widget_test.dart
```

[More projects by Rehan Ahmad](https://github.com/RehanAhmadDev)
