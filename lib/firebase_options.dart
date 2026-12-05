import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
      case TargetPlatform.macOS:
      case TargetPlatform.windows:
      case TargetPlatform.linux:
        return web;
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyBE1fWoys-3ziTP8oyf_ktvdVIoLDTlMBg',
    appId: '1:1098462663020:web:2fdd5015c1a5dba3b0a349',
    messagingSenderId: '1098462663020',
    projectId: 'bim493-chat-cab94',
    authDomain: 'bim493-chat-cab94.firebaseapp.com',
    storageBucket: 'bim493-chat-cab94.firebasestorage.app',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyA5aNPi9n0P_DBT0-du74DwN38KJz2MaT8',
    appId: '1:1098462663020:android:074ba74beedb9aebb0a349',
    messagingSenderId: '1098462663020',
    projectId: 'bim493-chat-cab94',
    storageBucket: 'bim493-chat-cab94.firebasestorage.app',
  );
}
