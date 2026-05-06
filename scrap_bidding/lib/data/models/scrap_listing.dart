class ScrapListing {
  final String id;
  final String title;
  final String description;
  final String category;
  final double weightKg;
  final double startingBidPrice;
  final double currentBidPrice;
  final String sellerId;
  final String sellerName;
  final List<String> imageUrls;
  final String status;
  final DateTime createdAt;
  final DateTime biddingEndsAt;
  final int totalBids;
  final String? location;

  const ScrapListing({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.weightKg,
    required this.startingBidPrice,
    required this.currentBidPrice,
    required this.sellerId,
    required this.sellerName,
    required this.imageUrls,
    required this.status,
    required this.createdAt,
    required this.biddingEndsAt,
    required this.totalBids,
    this.location,
  });

  bool get isOpen => status == 'open';
  bool get hasEnded => DateTime.now().isAfter(biddingEndsAt);
  double get pricePerKg => currentBidPrice / weightKg;

  factory ScrapListing.fromJson(Map<String, dynamic> json) {
    return ScrapListing(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      category: json['category'] as String,
      weightKg: (json['weight_kg'] as num).toDouble(),
      startingBidPrice: (json['starting_bid_price'] as num).toDouble(),
      currentBidPrice: (json['current_bid_price'] as num).toDouble(),
      sellerId: json['seller_id'] as String,
      sellerName: json['seller_name'] as String,
      imageUrls: List<String>.from(json['image_urls'] as List),
      status: json['status'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
      biddingEndsAt: DateTime.parse(json['bidding_ends_at'] as String),
      totalBids: json['total_bids'] as int,
      location: json['location'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'category': category,
      'weight_kg': weightKg,
      'starting_bid_price': startingBidPrice,
      'current_bid_price': currentBidPrice,
      'seller_id': sellerId,
      'seller_name': sellerName,
      'image_urls': imageUrls,
      'status': status,
      'created_at': createdAt.toIso8601String(),
      'bidding_ends_at': biddingEndsAt.toIso8601String(),
      'total_bids': totalBids,
      'location': location,
    };
  }

  ScrapListing copyWith({
    String? id,
    String? title,
    String? description,
    String? category,
    double? weightKg,
    double? startingBidPrice,
    double? currentBidPrice,
    String? sellerId,
    String? sellerName,
    List<String>? imageUrls,
    String? status,
    DateTime? createdAt,
    DateTime? biddingEndsAt,
    int? totalBids,
    String? location,
  }) {
    return ScrapListing(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      weightKg: weightKg ?? this.weightKg,
      startingBidPrice: startingBidPrice ?? this.startingBidPrice,
      currentBidPrice: currentBidPrice ?? this.currentBidPrice,
      sellerId: sellerId ?? this.sellerId,
      sellerName: sellerName ?? this.sellerName,
      imageUrls: imageUrls ?? this.imageUrls,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      biddingEndsAt: biddingEndsAt ?? this.biddingEndsAt,
      totalBids: totalBids ?? this.totalBids,
      location: location ?? this.location,
    );
  }
}
