import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:buku_diary/main.dart'; // Import ThemeProvider
import 'package:buku_diary/Authtentication/login.dart'; // Import LoginScreen

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Access the theme using Consumer or Provider.of
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return Scaffold(
          appBar: AppBar(
            title: const Text("Settings"),
          ),
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'Choose Mode:',
                  style: TextStyle(fontSize: 24),
                ),
                const SizedBox(height: 30),
                // Row with Light Theme (Sun) on the left and Dark Theme (Moon) on the right
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Light Theme Button (Sun Icon)
                    IconButton(
                      icon: const Icon(Icons.nightlight_round), // Sun Icon
                      iconSize: 40,
                      onPressed: () {
                        if (!themeProvider.isDarkMode) {
                          themeProvider.toggleTheme();
                        }
                      },
                    ),
                    const SizedBox(width: 40), // Add some spacing between the icons
                    // Dark Theme Button (Moon Icon)
                    IconButton(
                      icon: const Icon(Icons.wb_sunny), // Moon Icon
                      iconSize: 40,
                      onPressed: () {
                        if (themeProvider.isDarkMode) {
                          themeProvider.toggleTheme();
                        }
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 40),
                // Display the current theme
                Text(
                  themeProvider.isDarkMode ? 'Dark Theme' : 'Light Theme',
                  style: const TextStyle(fontSize: 20),
                ),
                const SizedBox(height: 40), // Add some spacing before the Logout button

                // Logout Button (Icon + Text)
                ElevatedButton.icon(
                  onPressed: () {
                    // Navigate back to LoginScreen
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => const LoginScreen()),
                    );
                  },
                  icon: const Icon(Icons.exit_to_app), // Logout Icon
                  label: const Text('Logout'),
                  style: ElevatedButton.styleFrom(
                    
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    textStyle: const TextStyle(fontSize: 18),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
