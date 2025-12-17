# Quick Start Guide ⚡

## For Complete Beginners

If you're brand new to Flutter, follow these steps exactly:

---

## 1️⃣ Install Flutter (If Not Already Installed)

Visit: https://flutter.dev/docs/get-started/install

Choose your operating system and follow the instructions.

---

## 2️⃣ Open Terminal

- **Windows:** Press `Win + R`, type `cmd`, press Enter
- **Mac:** Press `Cmd + Space`, type `terminal`, press Enter
- **Linux:** Press `Ctrl + Alt + T`

---

## 3️⃣ Navigate to Project

If the project is in your Downloads folder:

```bash
cd Downloads/runner_care_app
```

Adjust the path based on where you saved the project.

---

## 4️⃣ Get Dependencies

```bash
flutter pub get
```

Wait for it to finish (you'll see "Got dependencies!").

---

## 5️⃣ Start an Emulator

### Option A: Use Android Studio
1. Open Android Studio
2. Click "AVD Manager" (device icon)
3. Click the ▶️ play button next to a device

### Option B: Use Command Line

```bash
flutter emulators
```

This shows available emulators. Then start one:

```bash
flutter emulators --launch <emulator_id>
```

---

## 6️⃣ Run the App

```bash
flutter run
```

Wait 1-2 minutes for the first build. The app will open automatically!

---

## 7️⃣ Making Changes

1. Open `lib/home_screen.dart` in your favorite editor
2. Change some text or colors
3. Press `r` in the terminal where the app is running
4. See your changes instantly! ✨

---

## Common Commands

| Command | What it does |
|---------|--------------|
| `flutter run` | Start the app |
| `r` (while running) | Hot reload (see changes) |
| `R` (while running) | Hot restart (full restart) |
| `q` (while running) | Quit the app |
| `flutter doctor` | Check if everything is set up correctly |
| `flutter clean` | Clean build files (fixes some errors) |
| `flutter pub get` | Download dependencies |

---

## File Structure (What to Edit)

```
runner_care_app/
  ├── lib/
  │   ├── main.dart          ← Edit: App settings & theme
  │   └── home_screen.dart   ← Edit: UI and buttons
  ├── pubspec.yaml           ← Edit: Add packages/images
  └── SETUP_INSTRUCTIONS.md  ← Read: Detailed guide
```

**Main files to edit:**
- `lib/main.dart` - App configuration
- `lib/home_screen.dart` - Your home screen UI

**Don't edit:** android/, ios/, test/ folders (unless you know what you're doing)

---

## What Each Button Does (Currently)

All buttons show a message when tapped. They don't navigate anywhere yet.

**To add navigation later:**
1. Create new screen files
2. Use `Navigator.push()` to go to new screens
3. Check SETUP_INSTRUCTIONS.md for more details

---

## Stuck? Try These

### App won't run
```bash
flutter clean
flutter pub get
flutter run
```

### No devices found
Make sure an emulator is running or phone is connected via USB.

### Errors in code
- Check for typos
- Make sure every `{` has a matching `}`
- Read the error message (it usually tells you what's wrong!)

---

## Next Actions

✅ Run the app successfully
✅ Click all the buttons
✅ Try changing text or colors
✅ Read SETUP_INSTRUCTIONS.md for detailed explanations
✅ Start learning Dart basics

---

**You're all set! 🚀**

The app is ready to run. Just follow steps 3-6 above and you'll see it in action!
