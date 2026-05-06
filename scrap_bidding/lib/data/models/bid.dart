class Bid {
  final String id;
  final String listingId;
  final String bidderId;
  final String bidderName;
  final double amount;
  final DateTime placedAt;
  final bool isWinning;

  const Bid({
    required this.id,
    required this.listingId,
    required this.bidderId,
    required this.bidderName,
    required this.amount,
    required this.placedAt,
    required this.isWinning,
  });

  factory Bid.fromJson(Map<String, dynamic> json) {
    return Bid(
      id: json['id'] as String,
      listingId: json['listing_id'] as String,
      bidderId: json['bidder_id'] as String,
      bidderName: json['bidder_name'] as String,
      amount: (json['amount'] as num).toDouble(),
      placedAt: DateTime.parse(json['placed_at'] as String),
      isWinning: json['is_winning'] as bool,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'listing_id': listingId,
      'bidder_id': bidderId,
      'bidder_name': bidderName,
      'amount': amount,
      'placed_at': placedAt.toIso8601String(),
      'is_winning': isWinning,
    };
  }
}
