# Live Messaging Application

A real-time cross-platform messaging application built with **Flutter** and **Firebase Cloud Firestore**. Multiple users can exchange messages instantaneously over the internet with live synchronization, sender identification, and server-side timestamp ordering.

---

## Key Features

* **Real-Time Synchronization:** Powered by Cloud Firestore (`StreamBuilder`) for instant message delivery without manual refresh.
* **Server-Ordered Timeline:** Messages use `FieldValue.serverTimestamp()` and reverse-chronological rendering so the newest messages always appear at the bottom.
* **Multi-User Identification:** Users can set or switch their display name directly from the top AppBar to distinguish participants in a live conversation.
* **Resilient UI States:** Dedicated loading indicator, empty-conversation placeholder, optimistic send guard, and error feedback via `SnackBar`.
* **Cross-Platform Ready:** Configured for both **Web** (Chrome/Edge) and **Android** with a unified red and off-white Material 3 theme.

---

## Architecture & Project Structure

```text
lib/
├── main.dart               # Firebase initialization & Material 3 theme setup
├── firebase_options.dart   # Platform-specific Firebase configuration (Web & Android)
├── models/
│   └── message.dart        # Message model with Firestore serialization
└── screens/
    └── chat_screen.dart    # Real-time StreamBuilder feed, input bar & bubble layout
```

---

## Tech Stack

* **Framework:** Flutter 3.47.6 (Dart 3.13.5, Material 3)
* **Backend / Real-Time DB:** Firebase Core (`^5.2.0`) & Cloud Firestore (`^7.2.0`)
* **Supported Targets:** Web (Chrome, Edge) & Android

---

## Getting Started

1. **Clone the repository:**
   ```bash
   git clone https://github.com/lezki06/Live_Messaging_Application.git
   cd Live_Messaging_Application
   ```
2. **Install dependencies:**
   ```bash
   flutter pub get
   ```
3. **Configure Firebase:**
   * Create a Firebase project with **Cloud Firestore** enabled.
   * Add your Web credentials in `lib/firebase_options.dart` and place `google-services.json` under `android/app/` for Android builds.
4. **Run tests & launch:**
   ```bash
   flutter test
   flutter run -d chrome
   ```

---

## Verification Checklist

- [x] **Real-Time Delivery:** Messages sent from one browser/device appear immediately on other connected clients.
- [x] **Null-Safe Timestamp Handling:** Local optimistic writes before server timestamp confirmation fall back cleanly without runtime errors.
- [x] **Input Validation:** Empty or whitespace-only messages are ignored; submission is guarded against duplicate taps.
- [x] **Static Analysis & Tests:** `flutter analyze` and `flutter test` pass with zero issues.
