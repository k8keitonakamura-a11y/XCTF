// Import the Flutter material design package
// This provides all the UI widgets we'll use
import 'package:flutter/material.dart';

// Import our home screen (we'll create this next)
import 'home_screen.dart';

// This is the entry point of the app
// When you run the app, this function runs first
void main() {
  runApp(const MyApp());
}

// MyApp is the root widget of our application
// StatelessWidget means it doesn't change over time
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // MaterialApp is the container for our entire app
    // It provides navigation, themes, and more
    return MaterialApp(
      // This text appears in the task switcher on your phone
      title: 'Athlete Care Navigator',

      // Remove the debug banner in the top right corner
      debugShowCheckedModeBanner: false,

      // Define the color theme for the entire app
      theme: ThemeData(
        // Set blue as our primary color scheme
        // This will be used throughout the app
        primarySwatch: Colors.blue,

        // Use Material Design 3 for modern look
        useMaterial3: true,
      ),

      // Set the home screen as the first screen to display
      home: const HomeScreen(),
    );
  }
}
