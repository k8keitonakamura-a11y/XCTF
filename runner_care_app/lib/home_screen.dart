// Import the Flutter material design package
import 'package:flutter/material.dart';

// HomeScreen is the main screen of our app
// StatelessWidget means the UI doesn't change based on internal state
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Scaffold provides the basic structure for a screen
    // It includes app bar, body, and other layout elements
    return Scaffold(
      // Set a light blue background color for the entire screen
      backgroundColor: Colors.blue[50],

      // AppBar is the top bar of the screen
      appBar: AppBar(
        // Set the app bar to a nice blue color
        backgroundColor: Colors.blue[700],

        // Make the title text white
        foregroundColor: Colors.white,

        // Center the title in the app bar
        centerTitle: true,

        // The title text
        title: const Text(
          'Athlete Care Navigator',
          style: TextStyle(
            // Make the text bold
            fontWeight: FontWeight.bold,
            // Set the text size
            fontSize: 22,
          ),
        ),

        // Add some extra height to the app bar
        toolbarHeight: 70,
      ),

      // Body is the main content area below the app bar
      body: SafeArea(
        // SafeArea ensures content doesn't go under notches or navigation bars
        child: Padding(
          // Add padding around all sides for better spacing
          padding: const EdgeInsets.all(20.0),

          // Column arranges widgets vertically (top to bottom)
          child: Column(
            // Center items horizontally
            crossAxisAlignment: CrossAxisAlignment.center,

            children: [
              // Add some space from the top
              const SizedBox(height: 20),

              // Subtitle text
              const Text(
                'Please select the painful area',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.black87,
                  fontWeight: FontWeight.w500,
                ),
              ),

              // Add space between subtitle and buttons
              const SizedBox(height: 30),

              // Expanded makes the content take up all available space
              // This pushes the "Facility Search" button to the bottom
              Expanded(
                child: Column(
                  // Center the buttons vertically within this space
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Create the four main pain area buttons
                    _buildPainAreaButton(
                      context,
                      'Knee',
                      Icons.accessibility_new,
                    ),

                    const SizedBox(height: 15),

                    _buildPainAreaButton(
                      context,
                      'Ankle',
                      Icons.downhill_skiing,
                    ),

                    const SizedBox(height: 15),

                    _buildPainAreaButton(
                      context,
                      'Shin',
                      Icons.directions_walk,
                    ),

                    const SizedBox(height: 15),

                    _buildPainAreaButton(
                      context,
                      'Hamstring',
                      Icons.directions_run,
                    ),
                  ],
                ),
              ),

              // Add some space before the facility search button
              const SizedBox(height: 20),

              // Facility Search button at the bottom
              _buildFacilitySearchButton(context),

              // Add some space at the very bottom
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }

  // This is a helper method to create pain area buttons
  // It keeps our code organized and avoids repetition
  Widget _buildPainAreaButton(
    BuildContext context,
    String label,
    IconData icon,
  ) {
    // SizedBox with width and height creates a fixed-size container
    return SizedBox(
      // Make button full width of screen (minus padding)
      width: double.infinity,
      // Set a good height for easy tapping
      height: 70,

      // ElevatedButton is a material design button with elevation (shadow)
      child: ElevatedButton(
        // onPressed is called when the button is tapped
        onPressed: () {
          // Show a message when button is pressed
          // In a real app, this would navigate to another screen
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('You selected: $label'),
              duration: const Duration(seconds: 2),
            ),
          );
        },

        // Style defines how the button looks
        style: ElevatedButton.styleFrom(
          // Button color - nice blue
          backgroundColor: Colors.blue[600],

          // Text color - white for good contrast
          foregroundColor: Colors.white,

          // Add rounded corners (16 pixels radius)
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),

          // Add some elevation (shadow) for depth
          elevation: 4,

          // Add padding inside the button
          padding: const EdgeInsets.symmetric(vertical: 15),
        ),

        // Row arranges widgets horizontally (left to right)
        child: Row(
          // Center the icon and text horizontally
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Icon on the left
            Icon(
              icon,
              size: 30,
            ),

            // Space between icon and text
            const SizedBox(width: 12),

            // Button text
            Text(
              label,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // This is a helper method to create the facility search button
  Widget _buildFacilitySearchButton(BuildContext context) {
    return SizedBox(
      // Make button full width
      width: double.infinity,
      height: 60,

      // OutlinedButton has a border instead of filled background
      child: OutlinedButton(
        onPressed: () {
          // Show a message when button is pressed
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Opening Facility Search...'),
              duration: Duration(seconds: 2),
            ),
          );
        },

        // Style for the outlined button
        style: OutlinedButton.styleFrom(
          // Text and icon color
          foregroundColor: Colors.blue[700],

          // Border color and thickness
          side: BorderSide(
            color: Colors.blue[700]!,
            width: 2,
          ),

          // Rounded corners
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),

          // Padding inside the button
          padding: const EdgeInsets.symmetric(vertical: 15),
        ),

        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Search icon
            Icon(
              Icons.search,
              size: 28,
              color: Colors.blue[700],
            ),

            const SizedBox(width: 12),

            // Button text
            Text(
              'Facility Search',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.blue[700],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
