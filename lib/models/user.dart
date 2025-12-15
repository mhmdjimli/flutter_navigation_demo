// lib/models/user.dart
// Model untuk data user yang akan dikirim antar halaman

class User {
  final String name;
  final String email;
  final String bio;
  final String avatarUrl;

  User({
    required this.name,
    required this.email,
    required this.bio,
    required this.avatarUrl,
  });
}