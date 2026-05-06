# ScrapBid 🏭

A Flutter mobile application for bidding on scrap materials. Sellers can post scrap lots with starting prices, and buyers can place competitive bids in real time.

---

## Features (Planned)
- 🔐 Authentication (Email / Google Sign-In)
- 📦 Browse & search scrap listings by category
- 🔨 Place bids with real-time countdown timers
- 📸 Upload photos for scrap lots
- ⭐ Seller/buyer ratings & verification
- 🔔 Push notifications for bid updates
- 💳 Payment integration

## Tech Stack
| Layer | Technology |
|---|---|
| Framework | Flutter 3.x |
| State | Riverpod 2 |
| Navigation | GoRouter |
| Networking | Dio + Retrofit |
| Storage | SharedPreferences + FlutterSecureStorage |
| Backend (planned) | Firebase / Custom API |

## Project Structure
```
lib/
├── core/
│   ├── constants/       # App-wide constants
│   ├── theme/           # Colors, typography, themes
│   └── utils/           # Helpers, formatters
├── data/
│   ├── models/          # ScrapListing, Bid, User
│   ├── repositories/    # Data layer abstraction
│   └── services/        # API calls, Firebase
└── presentation/
    ├── screens/
    │   ├── auth/        # Login, Register
    │   ├── home/        # Main shell + bottom nav
    │   ├── bidding/     # Listings, Listing Detail, Place Bid
    │   └── profile/     # Profile, Settings
    ├── widgets/         # Shared reusable widgets
    └── providers/       # Riverpod providers
```

## Getting Started

### Prerequisites
- Flutter SDK >= 3.0.0
- Dart >= 3.0.0
- Android Studio or VS Code

### Installation
```bash
git clone https://github.com/YOUR_USERNAME/scrap_bidding.git
cd scrap_bidding
flutter pub get
flutter run
```

## Contributing
Pull requests are welcome. For major changes, please open an issue first.

## License
MIT
