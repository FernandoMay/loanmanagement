# Loan Management

Flutter loan management app using Clean Architecture with BLoC pattern.

## Features

- Loan creation and tracking
- Payment scheduling
- Status management (pending, paid, overdue)
- Business-specific fields

## Run

```bash
flutter pub get
flutter run
```

## Test

```bash
flutter test
```

## Architecture

- **BLoC** for state management
- **GetIt** for dependency injection
- **Mockito** for testing
- Clean Architecture layers: data → domain → presentation
