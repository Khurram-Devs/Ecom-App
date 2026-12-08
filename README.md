# Ecomm Flutter

A feature-rich e-commerce application built with Flutter, demonstrating modern mobile app architecture and best practices.

## Table of Contents

1. [Overview](#overview)
2. [Architecture](#architecture)
3. [Technologies & Dependencies](#technologies--dependencies)
4. [Installation & Setup](#installation--setup)
5. [Configuration](#configuration)
6. [Usage](#usage)
7. [Project Structure](#project-structure)
8. [Available Scripts](#available-scripts)

---

## Overview

**Ecomm Flutter** is a complete e-commerce mobile application built with Flutter. The app features user authentication (login/signup), a home screen with product categories, image sliders, and featured products, along with navigation between Home, Categories, Cart, and Profile screens.

The application uses a clean architecture with GetX for state management, Velocity X for UI shortcuts, and a constants-driven approach for colors, strings, and assets.

**Key Features:**
- Splash screen with branding
- Login and registration screens with form validation
- Home screen with:
  - Search functionality
  - Image sliders/carousel
  - Category and brand filters
  - Featured product displays
- Bottom navigation bar for switching between sections
- Social login icons integration
- Reusable widget components

---

## Architecture

The project follows a modular structure with clear separation of concerns:

```
lib/
├── consts/           # Constants (colors, strings, images, styles, lists)
├── widget_common/   # Reusable UI widgets
├── auth_screen/     # Authentication screens (Login, Signup)
├── Controller/      # GetX controllers (HomeController)
└── views/           # Main screens
    ├── home_screen/ # Home screen with UI components
    ├── category_screen/
    ├── cart_screen/
    └── profile_screen/
```

### Key Patterns

- **GetMaterialApp**: Used as the root widget for navigation and state management
- **GetX Obx**: Reactive programming pattern for state updates (HomeController.currentNavIndex)
- **Widget Composition**: Complex UIs built from reusable smaller widgets
- **Constants-Driven**: All colors, strings, images, and styles defined in `consts/` and exported via `consts.dart`

### Navigation Flow

1. **SplashScreen** (3-second delay) → **LoginScreen**
2. **LoginScreen** → **Home** (main navigation wrapper)
3. **Home** uses **BottomNavigationBar** with 4 tabs:
   - HomeScreen
   - CategoryScreen
   - CartScreen
   - ProfileScreen

---

## Technologies & Dependencies

### Primary Dependencies

| Package | Version | Purpose |
|---------|---------|---------|
| `flutter` | SDK | Flutter framework |
| `cupertino_icons` | ^1.0.8 | iOS-style icons |
| `velocity_x` | ^4.3.1 | UI shortcuts and extensions |
| `get` | ^4.7.2 | State management and navigation |

### Development Dependencies

| Package | Version | Purpose |
|---------|---------|---------|
| `flutter_test` | SDK | Flutter testing |
| `flutter_lints` | ^5.0.0 | Recommended lints |

### Key Features Enabled by Dependencies

- **GetX**: Reactive state management, easy navigation with `Get.to()`, `Get.put()`, and `Obx()` for reactive widgets
- **Velocity X**: Compact UI code with `.box()`, `.heightBox()`, `.width()`, `.make()` extension methods; `VxSwiper` for image carousels

---

## Installation & Setup

### Prerequisites

- [Flutter SDK](https://flutter.dev/docs/get-started/install) (3.7.2 or later)
- [Dart SDK](https://dart.dev/get-dart) (comes with Flutter)
- Code editor: [VS Code](https://code.visualstudio.com/) or [Android Studio](https://developer.android.com/studio)

### Clone & Run

```bash
# 1. Clone the repository
git clone <repository-url>
cd Ecomm-App

# 2. Install dependencies
flutter pub get

# 3. Verify the setup
flutter doctor

# 4. Run the application
flutter run
```

### Platform Support

The project supports multiple platforms:
- **Android**: `flutter run` or `flutter run -d android`
- **iOS**: `flutter run -d ios` (macOS required)
- **Web**: `flutter run -d chrome`
- **Desktop**: Linux, macOS, Windows (as defined in `.flutter`/platform configuration)

### Android Development

Ensure ANDROID_HOME is set and `adb` is available:
```bash
export ANDROID_HOME=$HOME/Library/Android/sdk  # macOS
export PATH=$PATH:$ANDROID_HOME/platform-tools:$ANDROID_HOME/tools
```

### iOS Development

- macOS required
- CocoaPods must be installed (`sudo gem install cocoapods`)
- Run `cd ios && pod install` after first clone or when adding new dependencies

---

## Configuration

### Environment Variables

No secret environment variables are required for this project. The application uses only publicly available assets and configuration.

### Available Configuration

The following configuration is defined in `lib/consts/consts.dart` and exported for use throughout the app:

| Constant | Type | Description |
|----------|------|-------------|
| `appname` | `String` | "Ecomm Mart" - App display name |
| `appversion` | `String` | "Version 1.0.0" - Current version |
| `credits` | `String` | "@Khurram Devs" - Developer credits |
| Color palette: `textfieldGrey`, `fontGrey`, `darkFontGrey`, `whiteColor`, `lightGrey`, `redColor`, `golden`, `lightgolden` |
| Image asset constants (ic*, img*) |
| Font families: `regular`, `semibold`, `bold` |
| Social icon list: `[icFacebookLogo, icGoogleLogo, icTwitterLogo]` |
| Slider image lists: `sliderList`, `secondsliderList` |
| Feature product image/title arrays |

### Customizing the App

- **App Name/Version**: Modify `pubspec.yaml` `version: 1.0.0+1`
- **Colors**: Edit `lib/consts/colors.dart`
- **Strings**: Edit `lib/consts/strings.dart`
- **Images/Icons**: Add assets to `assets/` directory and update `lib/consts/images.dart`
- **Fonts**: Add TTF fonts to `assets/fonts/` and update `pubspec.yaml` fonts section

---

## Usage

### Running the App

```bash
# Basic run
flutter run

# Run on specific platform
flutter run -d chrome     # Web
flutter run -d android    # Android
flutter run -d ios        # iOS (macOS only)

# With logging
flutter run --verbose

# Hot reload during development
# Press 'r' in the terminal or use IDE hot reload button
```

### Navigation

The app uses bottom navigation for primary navigation:

| Tab | Route |
|-----|-------|
| Home | HomeScreen |
| Categories | CategoryScreen |
| Cart | CartScreen |
| Account | ProfileScreen |

Programmatic navigation is handled via GetX:
- `Get.to(Home())` - Navigate to a new screen
- `Get.to(() => const LoginScreen())` - Navigate with named routes
- `controller.currentNavIndex.value = index` - Change bottom nav index programmatically

### Key Screens

#### Splash Screen
- Displayed on app launch with 3-second delay
- Shows branding logo, app name, version, and credits
- Automatically navigates to LoginScreen

#### Login Screen
- Email and password form fields
- "Forgot Password" link
- Login button navigates to Home
- Signup toggle to register screen
- Social login icons (Facebook, Google, Twitter)

#### Signup Screen
- Name, email, password, and retype password fields
- Terms and conditions checkbox
- Signup button (disabled until checkbox is checked)
- "Already have an account? Log in" link
- Social login icons

#### Home Screen
- Search bar at top
- Image sliders/carousel with auto-play
- Today's Deals and Flash Sale action buttons
- Category and Brand filter buttons
- Featured product grid with images and titles

#### Bottom Navigation
- Fixed bottom navigation bar with 4 items
- Active tab highlighted in red color
- Text labeled with semibold font family

---

## Project Structure

### `lib/consts/`
- **colors.dart**: Color constants used throughout the app
- **consts.dart**: Exports all consts files plus velocity_x and material packages
- **images.dart**: All image asset paths (icons and images)
- **list.dart**: Reusable lists (social icons, slider images, feature products)
- **strings.dart**: All string constants (app name, labels, titles)
- **styles.dart**: Font family constants (regular, semibold, bold)

### `lib/widget_common/`
- **applogo_widget.dart**: Reusable app logo widget (icon + box styling)
- **bg_widget.dart**: Background widget with decorative image
- **custom_textfield.dart**: Styled text field with label and border
- **our_button.dart**: Elevated button with custom styling
- **home_button.dart**: Bottom navigation action button (icon + title)

### `lib/auth_screen/`
- **login_screen.dart**: Login form and authentication UI
- **signup_screen.dart**: Registration form and authentication UI

### `lib/views/`
- **home_screen.dart**: Main home screen with sliders, categories, featured products
- **home.dart**: Navigation wrapper with bottom navigation bar and screen routing
- **category_screen.dart**: Category browsing screen
- **cart_screen.dart**: Shopping cart screen
- **profile_screen.dart**: User profile screen

### `lib/Controller/`
- **home_controller.dart**: GetX controller managing bottom navigation state

### `assets/`
- **images/**: Product images, slider images, brand icons, payment method icons
- **icons/**: Application icons and interface icons
- **fonts/**: Custom font files (sans_regular, sans_semibold, sans_bold)

---

## Available Scripts

| Command | Description |
|---------|-------------|
| `flutter pub get` | Install all dependencies defined in pubspec.yaml |
| `flutter pub upgrade` | Upgrade all dependencies to latest versions |
| `flutter pub outdated` | Check for newer versions of dependencies |
| `flutter analyze` | Run Dart analyzer with project lint rules |
| `flutter test` | Run Flutter widget tests |
| `flutter run` | Run the application on default device/platform |
| `flutter run -d chrome` | Run on web browser |
| `flutter run -d android` | Run on Android device/emulator |
| `flutter run -d ios` | Run on iOS device/simulator |
| `flutter build apk` | Build Android application package |
| `flutter build ios` | Build iOS application |
| `flutter build web` | Build web application |
| `flutter doctor` | Check environment setup and dependencies |

### Development Commands

```bash
# Analyze code for issues
flutter analyze

# Format code
flutter format .

# Run all tests
flutter test

# Check widget tree
flutter widgets debug

# Pull latest changes
git pull

# Push changes (after commit)
git push origin main
```

---

## Notes

### Asset Management
All images and icons are defined as constants in `lib/consts/images.dart`. New assets must:
1. Be placed in the `assets/` directory
2. Be added to the `pubspec.yaml` assets section
3. Be exported from `images.dart` constant

### State Management
The app uses **GetX** for state management. The `HomeController` uses `var currentNavIndex = 0.obs;` for reactive index tracking, wrapped in `Obx()` for automatic UI updates when the index changes.

### UI Styling
**Velocity X** provides extension methods throughout the codebase:
- `.text.*` for text styling
- `.heightBox()`, `.widthBox()` for spacing
- `.box.*` for container styling
- `.make()` / `.padding()` / `.rounded()` for quick widget composition

### Color Theme
The app uses a customized color palette:
- **Primary**: Red (`redColor`) - action buttons, highlights
- **Accent**: Golden (`golden`, `lightgolden`) - secondary actions
- **Background**: Transparent/white with light grey backgrounds
- **Text**: Greyscale palette from `textfieldGrey` to `darkFontGrey`

### Dark Mode
Currently, the app does not implement dark mode. All colors are defined for light mode only. To add dark mode, colors would need to be defined with `ColorScheme.light` and `ColorScheme.dark` in the theme.

---

## Screens Summary

| Screen | Key Features |
|--------|-------------|
| **SplashScreen** | Branded launch screen, 3s auto-transition |
| **LoginScreen** | Email/password auth, social login toggles |
| **SignUpScreen** | Full registration form, terms agreement |
| **HomeScreen** | Search, sliders, categories, featured products |
| **CategoryScreen** | Category browsing (placeholder) |
| **CartScreen** | Cart management (placeholder) |
| **ProfileScreen** | User profile (placeholder) |

---

## License

This project is private and intended for internal use. No publishing to pub.dev is permitted without authorization (`publish_to: 'none'` in pubspec.yaml).