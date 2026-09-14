class Contact {
  final String name;
  final String email;
  final String phone;
  final String? category; // Null Safety (opsional)
  final bool isFavorite;

  Contact({
    required this.name,
    required this.email,
    required this.phone,
    this.category,
    this.isFavorite = false,
  });
}