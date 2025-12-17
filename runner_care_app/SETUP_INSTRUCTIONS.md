# Runner Care App - Setup Instructions 🏃

Welcome to your first Flutter app! This guide will help you get started.

---

## Prerequisites

Before you begin, make sure you have:
- ✅ Flutter SDK installed on your computer
- ✅ An IDE (VS Code or Android Studio)
- ✅ An emulator or physical device to test the app

If you haven't installed Flutter yet, visit: https://flutter.dev/docs/get-started/install

---

## Step-by-Step Setup

### Step 1: Create the Project (Already Done!)

The project structure has been created for you. You should see:

```
runner_care_app/
  ├── lib/
  │   ├── main.dart          ← App entry point (EDITED)
  │   └── home_screen.dart   ← Home screen UI (CREATED)
  ├── pubspec.yaml
  ├── android/
  ├── ios/
  └── ... (other files)
```

### Step 2: Navigate to the Project Folder

Open your terminal and run:

```bash
cd runner_care_app
```

### Step 3: Get Dependencies

Run this command to download all required packages:

```bash
flutter pub get
```

### Step 4: Check Connected Devices

Make sure you have a device or emulator running:

```bash
flutter devices
```

You should see at least one device listed.

### Step 5: Run the App

Start your app with:

```bash
flutter run
```

The app will compile and launch on your device!

---

## What You'll See

When the app runs, you'll see:

1. **Top Bar (AppBar)**
   - Blue background
   - Title: "Athlete Care Navigator"

2. **Subtitle**
   - "Please select the painful area"

3. **Four Blue Buttons** (vertically stacked)
   - 🏃 Knee
   - ⛷️ Ankle
   - 🚶 Shin
   - 🏃 Hamstring

   Each button shows a message when tapped!

4. **Bottom Button**
   - 🔍 Facility Search (outlined style)

---

## Files Explained

### `lib/main.dart`

This is the **entry point** of your app.

- Contains the `main()` function (runs first)
- Sets up the app theme (blue color scheme)
- Defines which screen to show first (HomeScreen)

**What to learn:**
- `MaterialApp`: Container for the entire app
- `theme`: Defines colors and styles for the whole app
- `home`: The first screen users see

### `lib/home_screen.dart`

This is the **home screen UI**.

- Contains the HomeScreen widget
- Defines the layout with Scaffold
- Creates all the buttons and text

**What to learn:**
- `Scaffold`: Basic screen structure (AppBar + Body)
- `Column`: Arranges widgets vertically
- `ElevatedButton`: Raised button with shadow
- `OutlinedButton`: Button with border only

---

## How to Make Changes

### Change the App Title

Open `lib/home_screen.dart`, find this line (around line 23):

```dart
title: const Text('Athlete Care Navigator', ...
```

Change the text to anything you like!

### Change Button Colors

Find this line (around line 105):

```dart
backgroundColor: Colors.blue[600],
```

Try changing `blue` to:
- `Colors.green[600]`
- `Colors.purple[600]`
- `Colors.orange[600]`

### Add More Buttons

In `lib/home_screen.dart`, find the Column with the four buttons (around line 61).

Add another button by copying this pattern:

```dart
_buildPainAreaButton(
  context,
  'Your New Area',
  Icons.favorite,
),

const SizedBox(height: 15),
```

---

## Troubleshooting

### Issue: "flutter command not found"
**Solution:** Flutter is not installed or not in your PATH. Reinstall Flutter.

### Issue: "No devices available"
**Solution:** Start an emulator or connect a physical device.

### Issue: "Build failed"
**Solution:** Run `flutter clean` then `flutter pub get` and try again.

---

## Next Steps

Once you're comfortable with this screen, you can:

1. **Add Navigation**
   - Create separate screens for each pain area
   - Learn about `Navigator.push()`

2. **Add State Management**
   - Track which area the user selected
   - Learn about `StatefulWidget`

3. **Connect to a Database**
   - Store user data
   - Learn about `sqflite` or `Firebase`

4. **Add the Facility Search Feature**
   - Integrate maps (Google Maps)
   - Show nearby medical facilities

---

## Resources for Learning

- **Official Flutter Documentation:** https://flutter.dev/docs
- **Flutter YouTube Channel:** https://www.youtube.com/flutterdev
- **Dart Language Tour:** https://dart.dev/guides/language/language-tour
- **Flutter Widget Catalog:** https://flutter.dev/docs/development/ui/widgets

---

## Understanding the Code Structure

### Key Concepts for Beginners:

1. **Widgets**
   - Everything in Flutter is a widget
   - Widgets are building blocks of your UI
   - Examples: Text, Button, Column, Row

2. **const Keyword**
   - Used for values that never change
   - Improves app performance
   - Example: `const Text('Hello')`

3. **BuildContext**
   - Represents the location of a widget in the tree
   - Needed for navigation, themes, etc.

4. **Stateless vs Stateful**
   - **StatelessWidget**: UI doesn't change (our current app)
   - **StatefulWidget**: UI can change based on user actions

---

## Tips for Success

✨ **Read the comments!** Every line has an explanation.

✨ **Experiment!** Change colors, text, and sizes. See what happens!

✨ **Use hot reload:** Press `r` in the terminal while the app is running to see changes instantly.

✨ **Google is your friend:** Search "Flutter [what you want to do]" for examples.

✨ **Start small:** Don't try to build everything at once. Add features one at a time.

---

## Questions?

If you get stuck:
1. Read the error message carefully
2. Check the comments in the code
3. Search on Stack Overflow
4. Ask in Flutter community forums

---

**Happy coding! 🎉**

You've just created your first Flutter app. Keep learning and building!
