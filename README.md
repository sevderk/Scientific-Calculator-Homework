# 🧮 Scientific Calculator

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-3.x-02569B?style=for-the-badge&logo=flutter&logoColor=white" />
  <img src="https://img.shields.io/badge/Dart-3.x-0175C2?style=for-the-badge&logo=dart&logoColor=white" />
  <img src="https://img.shields.io/badge/Material_3-Design-6750A4?style=for-the-badge&logo=material-design&logoColor=white" />
  <img src="https://img.shields.io/badge/License-MIT-A8C5B5?style=for-the-badge" />
</p>

<p align="center">
  A highly modern, minimalist scientific calculator built with Flutter.<br/>
  Features a handcrafted pastel colour system, smooth micro-animations, live expression preview,<br/>
  and a clean MVC-style architecture separating all business logic from the UI.
</p>

---

## ✨ Features

### 🔢 Calculator Functions
| Category | Buttons |
|---|---|
| **Arithmetic** | `+` `−` `×` `÷` `%` |
| **Scientific** | `sin` `cos` `tan` `log` `√` `^` |
| **Utility** | `(` `)` `C` `⌫` `.` |
| **Numbers** | `0 – 9` |

### 🧠 Smart Expression Engine
- **Live preview** — the result updates with every keystroke, so you see the answer as you type
- **DEG / RAD toggle** — switch between degree and radian mode for trigonometric functions with a single tap; the chip in the AppBar animates between the two states
- **Operator chaining** — after pressing `=`, you can immediately press an operator to chain calculations from the result
- **Smart backspace** — `⌫` deletes multi-character tokens (`sin(`, `cos(`, `√(`, …) as a single unit, not character-by-character
- **Implicit multiplication** — expressions like `2(3+1)` are automatically interpreted as `2*(3+1)`
- **Graceful errors** — division by zero, invalid syntax, and overflow all display a styled `Error` state in the result colour; the next keypress resets cleanly

### 🎨 Design System
- **Dual pastel themes** — fully custom `ColorScheme` for both Light and Dark modes with zero harsh primary colours
- **Animated theme toggle** — rotating icon button in the AppBar switches modes instantly
- **Micro-animations** — every button has a spring-back scale animation on press (90 ms forward / 220 ms ease-out release)
- **Coloured shadows** — operator, scientific, and equals buttons cast tinted drop-shadows that match their background
- **Responsive layout** — display and button grid flex-expand to fill any screen size without fixed pixel heights

---

## 🎨 UI Previews

### Light Mode — *Morning Mist*
> Ivory-white scaffold · Soft lavender-violet operators · Sage-green equals · Pale rose Clear button

| Token | Colour | Role |
|---|---|---|
| Background | `#F5F4F8` | Scaffold fill |
| Surface | `#FFFFFF` | Display panel |
| Number buttons | `#EDEBF5` | Digit keys |
| Operator buttons | `#E8E3F5` | `÷` `×` `−` `+` `%` |
| Scientific buttons | `#D4CCF0` | `sin` `cos` `tan` `log` `√` `^` |
| Equals button | `#A8C5B5` | `=` (sage green) |
| Clear button | `#EDD5D5` | `C` (pastel rose) |

### Dark Mode — *Deep Twilight*
> Deep-space indigo scaffold · Muted periwinkle operators · Mint-green equals · Dark rose Clear button

| Token | Colour | Role |
|---|---|---|
| Background | `#13111C` | Scaffold fill |
| Surface | `#1E1B2E` | Display panel |
| Number buttons | `#252236` | Digit keys |
| Operator buttons | `#2E2A45` | `÷` `×` `−` `+` `%` |
| Scientific buttons | `#312D4D` | `sin` `cos` `tan` `log` `√` `^` |
| Equals button | `#6DB89E` | `=` (mint green) |
| Clear button | `#4A2828` | `C` (dark rose) |

---

## Screenshots

<p align="center">
<img src="https://github.com/user-attachments/assets/ad7b0329-3048-4987-ae7e-87704bbfc037" width="500" />
<img src="https://github.com/user-attachments/assets/cccd2a06-4c69-4cdb-87a1-80fa1856e098" width="500" />
</p>
---

## 🏗️ Architecture

```
lib/
├── main.dart                        # App entry point; MaterialApp + ThemeMode wiring
│
├── controllers/
│   └── calculator_controller.dart   # Business logic (ChangeNotifier)
│                                    #   • Expression string building
│                                    #   • math_expressions evaluation
│                                    #   • DEG/RAD degree-wrapping
│                                    #   • Live preview & error handling
│
├── screens/
│   └── calculator_screen.dart       # Pure UI — reads controller via ListenableBuilder
│                                    #   • _DisplayPanel  (expression + result rows)
│                                    #   • _ButtonGrid    (7 rows × 4 columns)
│                                    #   • _CalcButton    (animated, themed button)
│
└── theme/
    ├── app_theme.dart               # Full light + dark ThemeData with pastel palette
    └── app_colors.dart              # AppColors helper (semantic colour getters)
```

**Data flow:** `_CalcButton.onTap` → `CalculatorController.onButtonPressed()` → `notifyListeners()` → `ListenableBuilder` rebuilds `_DisplayPanel`.

---

## 🛠️ Tech Stack

| Tool | Version | Purpose |
|---|---|---|
| [Flutter](https://flutter.dev) | `>=3.0.0` | UI framework |
| [Dart](https://dart.dev) | `>=3.0.0` | Language (uses records, pattern matching) |
| [google_fonts](https://pub.dev/packages/google_fonts) | `^6.2.1` | **Outfit** typeface (weights 300–700) |
| [math_expressions](https://pub.dev/packages/math_expressions) | `^2.6.0` | Safe expression parsing & evaluation |
| [flutter_lints](https://pub.dev/packages/flutter_lints) | `^3.0.0` | Strict lint rules |
| Material 3 | built-in | `useMaterial3: true`, full `ColorScheme` |

---

## 🚀 Getting Started

### Prerequisites

Ensure you have the Flutter SDK installed and a target device or emulator ready.

```bash
# Verify your Flutter installation
flutter doctor
```

> See the [Flutter installation guide](https://docs.flutter.dev/get-started/install) if Flutter is not yet on your system.

### Installation

```bash
# 1. Clone the repository
git clone https://github.com/your-username/scientific-calculator.git
cd scientific-calculator

# 2. Install dependencies
flutter pub get

# 3. Run on your connected device / emulator
flutter run
```

### Targeting a specific platform

```bash
flutter run -d android    # Android emulator or physical device
flutter run -d ios        # iOS simulator (macOS only)
flutter run -d chrome     # Web (Chrome)
flutter run -d windows    # Windows desktop
```

### Build a release APK

```bash
flutter build apk --release
# Output: build/app/outputs/flutter-apk/app-release.apk
```

---

## 🧪 How It Works — Expression Evaluation

The `CalculatorController` processes a button press in four steps:

1. **Build** — Appends the token to the expression string. Multi-character tokens (`sin(`, `cos(`, `√(`) are added and removed atomically.
2. **Normalise** — Display glyphs are converted to ASCII math (`÷ → /`, `× → *`, `− → -`, `√( → sqrt(`, `log( → log10(`).
3. **Degree-wrap** (when in DEG mode) — A parenthesis-matching walk rewrites `sin(x)` to `sin((x)*0.017453…)` before parsing.
4. **Parse & evaluate** — `math_expressions` parses the expression with full operator precedence and BODMAS rules; `ContextModel` binds `π` and `e`.

```
User types: sin(30) =
Expression:  sin(30)
Normalised:  sin(30)         (no ASCII change needed)
Deg-wrapped: sin((30)*0.01745329…)
Result:      0.5             ✓
```

---

## 📄 License

This project is licensed under the **MIT License** — see the [LICENSE](LICENSE) file for details.

---

<p align="center">Built with ❤️ and Flutter</p>
