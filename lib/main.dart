import 'package:material_ui/material_ui.dart';

import 'package:profile_settings_form/screens/profile_settings_screen.dart';

void main() {
  runApp(const ProfileSettingsApp());
}

/// Root application widget for the Profile Settings Form app.
class ProfileSettingsApp extends StatelessWidget {
  const ProfileSettingsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Profile Settings',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0F766E)),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF5F7F9),
      ),
      home: const ProfileSettingsScreen(),
    );
  }
}
