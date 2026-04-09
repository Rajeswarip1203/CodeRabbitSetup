# LoginDemo

Small SwiftUI iOS sample app with a single login screen. The code is intentionally simple so you can compare review feedback from GitHub Copilot Review and CodeRabbit on the same change set.

## Project structure

- `LoginDemo.xcodeproj`: Xcode project
- `LoginDemo/`: SwiftUI app source

## What the app does

- Shows email and password fields
- Validates empty fields
- Performs a simple fake sign-in
- Displays success or validation errors

## Open the project

1. Open `LoginDemo.xcodeproj` in Xcode.
2. Select an iOS simulator.
3. Run the `LoginDemo` app target.

## Suggested review comparison

To compare Copilot Review vs CodeRabbit Review, use a small PR with a few deliberate review-worthy areas.

Examples:

- `LoginViewModel.signIn()` currently uses a simulated delay and local validation only.
- The email validation is intentionally basic.
- The password visibility toggle and loading state are straightforward, not abstracted.

You can ask each reviewer to focus on:

- UI/UX issues
- SwiftUI state management
- validation edge cases
- testability
- naming and code organization

## Notes

- This repository was created without running Xcode project generators in the terminal.
- Xcode is still required locally to build and run the iOS app.
