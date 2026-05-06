class AppUser {
  final String id;
  final String name;
  final String email;
  final String? phone;
  final String? avatarUrl;
  final String role; // 'buyer', 'seller', 'both'
  final double rating;
  final int totalTransactions;
  final DateTime createdAt;
  final bool isVerified;

  const AppUser({
    required this.id,
    required this.name,
    required this.email,
    this.phone,
    this.avatarUrl,
    required this.role,
    required this.rating,
    required this.totalTransactions,
    required this.createdAt,
    required this.isVerified,
  });

  factory AppUser.fromJson(Map<String, dynamic> json) {
    return AppUser(
      id: json['id'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      phone: json['phone'] as String?,
      avatarUrl: json['avatar_url'] as String?,
      role: json['role'] as String,
      rating: (json['rating'] as num).toDouble(),
      totalTransactions: json['total_transactions'] as int,
      createdAt: DateTime.parse(json['created_at'] as String),
      isVerified: json['is_verified'] as bool,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'avatar_url': avatarUrl,
      'role': role,
      'rating': rating,
      'total_transactions': totalTransactions,
      'created_at': createdAt.toIso8601String(),
      'is_verified': isVerified,
    };
  }

  bool get isSeller => role == 'seller' || role == 'both';
  bool get isBuyer => role == 'buyer' || role == 'both';

  AppUser copyWith({
    String? id,
    String? name,
    String? email,
    String? phone,
    String? avatarUrl,
    String? role,
    double? rating,
    int? totalTransactions,
    DateTime? createdAt,
    bool? isVerified,
  }) {
    return AppUser(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      role: role ?? this.role,
      rating: rating ?? this.rating,
      totalTransactions: totalTransactions ?? this.totalTransactions,
      createdAt: createdAt ?? this.createdAt,
      isVerified: isVerified ?? this.isVerified,
    );
  }
}
