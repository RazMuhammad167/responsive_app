# responsive_app

Responsive Studio is a Flutter MVVM experience that adapts to mobile, tablet, and desktop form factors. It starts with a gradient splash screen and transitions into a drawer-backed home dashboard whose layouts reconfigure based on breakpoints (<600, 600‑1199, ≥1200).

## Features
- MVVM glue: `SplashViewModel` handles splash timing and `HomeViewModel` powers the drawer menu + dashboard cards.
- Responsive layout widget that reads `MediaQuery.of(context).size`, drives a `LayoutBuilder`, and returns dedicated mobile/tablet/desktop widgets.
- Three layout modes: mobile (single-column feed), tablet (two columns + stats panel), desktop (three-column grid plus live indicators) with `Flexible`/`Expanded` ensuring balanced spacing.
- Responsive `GridView` that adjusts `crossAxisCount` according to the available width and renders professional cards.
- Themed UI with adaptive chips, gradients, and drawer styling for a polished feel.

## Getting Started

1. Install Flutter & Dart (https://flutter.dev/docs/get-started/install).  
2. Fetch dependencies: `flutter pub get`.  
3. Run on your preferred device/emulator: `flutter run`.

## Testing

- `flutter analyze` (passes).  
- The included widget test verifies the splash screen content via `ResponsiveApp`.
