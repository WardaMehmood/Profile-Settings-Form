/// Immutable model representing locally saved profile settings.
class UserProfile {
  const UserProfile({
    this.name = '',
    this.email = '',
    this.bio = '',
  });

  final String name;
  final String email;
  final String bio;

  bool get hasData =>
      name.trim().isNotEmpty ||
      email.trim().isNotEmpty ||
      bio.trim().isNotEmpty;
}
