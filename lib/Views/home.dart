import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:buku_diary/Views/notes.dart';
import 'package:buku_diary/Views/setting.dart'; // Import Settings page
import 'package:buku_diary/Views/create_note.dart'; // Import CreateNotePage

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            // Image next to the text
            Image.asset(
              'lib/assets/app.png',
              height: 30, // Image size
              width: 20,
            ),
            const SizedBox(width: 10), // Space between image and text
            const Text(
              'Oreno Diary',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              // Navigate to Settings page when icon is pressed
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SettingsPage()),
              );
            },
          ),
        ],
      ),
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Background image
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage("lib/assets/oreno.png"),
                fit: BoxFit.cover, // Image fills the entire container
              ),
            ),
          ),
          // Apply blur effect to image
          BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 5.0, sigmaY: 5.0), // Set blur effect
            child: Container(
              color: Colors.black.withOpacity(0), // Transparent color to apply the blur effect
            ),
          ),
          // Center content on top of blurred image
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center, // Center all content
              children: [
                // Positioned text 'KELOMPOK 13' above the image
                Positioned(
                  top: 20, // Adjust the top position as needed
                  child: Text(
                    'KELOMPOK 13',
                    style: TextStyle(
                      fontSize: 32, // Adjust font size
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 20), // Space between text and the first row of cards

                // Card 1
                Card(
                  elevation: 5,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  child: Row(
                    children: [
                      Image.asset('lib/assets/pedro.jpg', width: 60, height: 60), // Replace with your image path
                      SizedBox(width: 10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            'Pedro Marcel Hutagaol',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text('11323034'),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10), // Space between cards

                // Card 2
                Card(
                  elevation: 5,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  child: Row(
                    children: [
                      Image.asset('lib/assets/natasya.png', width: 60, height: 60), // Replace with your image path
                      SizedBox(width: 10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            'Natasya Siahaan',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text('11323053'),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10), // Space between cards

                // Card 3
                Card(
                  elevation: 5,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  child: Row(
                    children: [
                      Image.asset('lib/assets/febyanti.png', width: 60, height: 60), // Replace with your image path
                      SizedBox(width: 10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            'Febyanti Hutahaean',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text('11323055'),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10), // Space between cards

                // Card 4
                Card(
                  elevation: 5,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  child: Row(
                    children: [
                      Image.asset('lib/assets/enjel.png', width: 60, height: 60), // Replace with your image path
                      SizedBox(width: 10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            'Anjelika Simamora',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text('11323057'),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 80), // Space between card row and 'WELCOME TO ORENO DIARY' text
                // WELCOME TO ORENO DIARY text
                Text(
                  'WELCOME TO ORENO DIARY',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 40), // Space between text and button
                // Get Started button
                ElevatedButton(
                  onPressed: () {
                    // Navigate to CreateNotePage when button is pressed
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const Notes()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15), // Button padding
                    textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold), // Text style
                  ),
                  child: const Text('Get Started'),
                ),
              ],
            ),
          ),
        ],
      ),
      // Custom Bottom Navigation Bar
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center, // Center the Row's children
          children: [
            // Add Spacer to push both icons to the center
            Spacer(),
            IconButton(
              icon: const Icon(Icons.home),
              onPressed: () {
                // Navigate to HomePage
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const HomePage()),
                );
              },
            ),
            Spacer(flex: 2), // Use a slightly bigger space between the two icons
            IconButton(
              icon: const Icon(Icons.notes),
              onPressed: () {
                // Navigate to Notes Page (current page)
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const Notes()),
                );
              },
            ),
            Spacer(),
          ],
        ),
      ),
    );
  }
}
