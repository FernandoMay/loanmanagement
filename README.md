# LoanManager

A Flutter loan management app built with Clean Architecture and BLoC pattern.

## Brand

- **Name:** LoanManager
- **Primary Color:** Green (#388E3C)
- **Material 3:** Enabled

## Features

- Loan creation and tracking
- Payment scheduling
- Status management (pending, paid)
- Business-specific fields

## Architecture

- **BLoC** for state management
- **GetIt** for dependency injection
- **Mockito** for testing
- Clean Architecture layers: data → domain → presentation

## Run

```bash
flutter pub get
flutter run
```

## Test

```bash
flutter test
```

## CI/CD

This project uses GitHub Actions for continuous integration. See `.github/workflows/flutter.yml`.
