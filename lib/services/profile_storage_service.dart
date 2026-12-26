import 'package:shared_preferences/shared_preferences.dart';

import 'package:profile_settings_form/models/user_profile.dart';

/// Handles local persistence of profile fields using [SharedPreferences].
class ProfileStorageService {
  static const String _nameKey = 'profile_name';
  static const String _emailKey = 'profile_email';
  static const String _bioKey = 'profile_bio';

  /// Reads previously saved profile values from local storage.
  Future<UserProfile> loadProfile() async {
    final prefs = await SharedPreferences.getInstance();
    return UserProfile(
      name: prefs.getString(_nameKey) ?? '',
      email: prefs.getString(_emailKey) ?? '',
      bio: prefs.getString(_bioKey) ?? '',
    );
  }

  /// Persists the user's [profile] values to local storage.
  Future<void> saveProfile(UserProfile profile) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_nameKey, profile.name);
    await prefs.setString(_emailKey, profile.email);
    await prefs.setString(_bioKey, profile.bio);
  }
}
