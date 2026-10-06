# Flutter Buttons & Navigation

A multi-screen Flutter app demonstrating Material 3 button variants and navigation techniques
(`push`, `pop`, `pushReplacement`, and named routes).

**Name:** Pujan Rasaili  
**Course:** MAD

## Screens

| Screen | Route | Description |
|---|---|---|
| Login | `/` | Email + password, Login button |
| Button Gallery | `/buttons` | All button variants, grouped in sections |
| Details | `/details` | Info text + Back button |
| Profile | `/profile` | Name, role, email, Edit Profile, Back |
| Settings | `/settings` | Switches + Back |
| Add | `/add` | Simple form, Save / Cancel |

## Button Variants Used

- ElevatedButton, FilledButton, FilledButton.tonal, OutlinedButton, TextButton
- Buttons with icons (`.icon` constructors)
- IconButton (standard, filled, filled tonal, outlined)
- FloatingActionButton (extended)
- SegmentedButton
- Custom-styled buttons (stadium shape, red logout button, full-width button)

## Navigation Methods Demonstrated

| Method | Where used |
|---|---|
| `Navigator.push()` | Gallery -> Profile, Gallery -> Settings |
| `Navigator.pop()` | Back buttons on Details, Profile, Settings, Add |
| `Navigator.pushReplacement()` | Login -> Gallery, Logout -> Login |
| `Navigator.pushNamed()` | Gallery -> Details / Add / Settings (routes defined in `MaterialApp`) |

## Navigation Flow

```
LOGIN --(pushReplacement)--> BUTTON GALLERY --push / pushNamed--> PROFILE / DETAILS / SETTINGS / ADD
                                    ^                                          |
                                    +---------------- pop (Back) --------------+
BUTTON GALLERY --(Logout, pushReplacement)--> LOGIN
```

## Screenshots

| Login | Button Gallery | Profile |
|---|---|---|
| ![Login](c:\Users\ASUS\OneDrive\Pictures\Screenshots\Screenshot 2026-10-06 201657.png) | ![Gallery](c:\Users\ASUS\OneDrive\Pictures\Screenshots\Screenshot 2026-10-06 202427.png) | ![Profile](c:\Users\ASUS\OneDrive\Pictures\Screenshots\Screenshot 2026-10-06 203436.png) |

| Details | Settings | Add |
|---|---|---|
| ![Details](c:\Users\ASUS\OneDrive\Pictures\Screenshots\Screenshot 2026-10-06 202448.png) | ![Settings](c:\Users\ASUS\OneDrive\Pictures\Screenshots\Screenshot 2026-10-06 202506.png) | ![Add](c:\Users\ASUS\OneDrive\Pictures\Screenshots\Screenshot 2026-10-06 202610.png) |

## How to Run

```bash
git clone https://github.com/pujanrasaili/flutter-buttons-navigation.git
cd flutter-buttons-navigation
flutter pub get
flutter run
```

## Project Structure

```
lib/
  main.dart                          # MaterialApp, theme and named routes
  screens/
    login_screen.dart
    button_gallery_screen.dart
    details_screen.dart
    profile_screen.dart
    settings_screen.dart
    add_screen.dart
  widgets/
    section_title.dart               # reusable heading widget
screenshots/
```
