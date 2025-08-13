<div align="center">
  <h1>📱 Expenses Tracker App</h1>
  <img src="assets/screenshots/app_light.png" alt="App Screenshot Light" width="300"/>
  <img src="assets/screenshots/app_dark.png" alt="App Screenshot Dark" width="300"/>
</div>

---

## Overview

**Expenses Tracker** is a cross-platform Flutter application for tracking daily expenses. It features a modern UI, light/dark theme switching, and interactive charts for visualizing spending by category. The app is designed for both mobile and desktop platforms, providing a seamless experience everywhere.

## Features

- Add, view, and remove expenses
- Categorize expenses (Food, Travel, Leisure, Work)
- Responsive layout for mobile and desktop
- Light and dark theme support (toggle in-app)
- Animated charts for expense breakdown
- Undo expense deletion with SnackBar
- Intuitive and adaptive UI

## Screenshots

<div align="center">
  <img src="assets/screenshots/app_light.png" alt="Light Mode" width="250"/>
  <img src="assets/screenshots/app_dark.png" alt="Dark Mode" width="250"/>
</div>

## Demo Video

▶️ [Watch Demo on Appetize.io](https://appetize.io/app/b_yqi5ep7jpgf7cjvvzqof2nea6a)

## Getting Started

### Prerequisites

- [Flutter SDK](https://flutter.dev/docs/get-started/install)
- Dart 3.0 or later

### Installation

1. **Clone the repository:**
   ```bash
   git clone https://github.com/SolomonB127/Expenses.git
   cd flutter_expenses_tracker
   ```
2. **Install dependencies:**
   ```bash
   flutter pub get
   ```
3. **Run the app:**
   ```bash
   flutter run
   ```

### Running on Web

```bash
flutter run -d chrome
```

## Project Structure

- `lib/`
  - `main.dart` – App entry point
  - `models/expense.dart` – Expense model and category logic
  - `theme/` – App theming and gradient backgrounds
  - `widgets/` – UI components (expenses list, chart, new expense form)

## Contributing

Pull requests are welcome! For major changes, please open an issue first to discuss what you would like to change.

## License

This project is licensed under the MIT License.
