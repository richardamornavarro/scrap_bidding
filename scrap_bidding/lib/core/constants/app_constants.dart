class AppConstants {
  AppConstants._();

  static const String appName = 'ScrapBid';
  static const String appVersion = '1.0.0';

  // API
  static const String baseUrl = 'https://api.scrapbid.com'; // Replace with your actual API

  // Shared Preferences Keys
  static const String keyAuthToken = 'auth_token';
  static const String keyUserId = 'user_id';
  static const String keyOnboardingDone = 'onboarding_done';

  // Bid Status
  static const String bidStatusOpen = 'open';
  static const String bidStatusClosed = 'closed';
  static const String bidStatusAwarded = 'awarded';

  // Scrap Categories
  static const List<String> scrapCategories = [
    'Metals',
    'Plastics',
    'Electronics',
    'Paper & Cardboard',
    'Glass',
    'Rubber',
    'Textiles',
    'Others',
  ];

  // Pagination
  static const int defaultPageSize = 20;

  // Timeouts
  static const int connectTimeoutMs = 10000;
  static const int receiveTimeoutMs = 30000;
}
