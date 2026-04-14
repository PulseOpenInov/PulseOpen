import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

/// Options Firebase pour Android et web.
///
/// **Web :** créez une application Web dans la console Firebase (Paramètres du
/// projet → Vos applications), copiez l’**App ID** complet et remplacez la
/// valeur de [web] ci‑dessous (ou régénérez ce fichier avec FlutterFire après
/// installation de la [Firebase CLI](https://firebase.google.com/docs/cli) :
/// `dart pub global run flutterfire_cli:flutterfire configure --platforms=android,web`).
class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyBe7nmY_ChkKOIvT7z9ezJzLFiRCeUPFn8',
    appId: '1:954551225019:android:527b30b95a06b2aa21b79e',
    messagingSenderId: '954551225019',
    projectId: 'pulse-bccf8',
    storageBucket: 'pulse-bccf8.firebasestorage.app',
  );

  /// TODO: remplacer par l’App ID Web exact depuis la console Firebase.
  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyBe7nmY_ChkKOIvT7z9ezJzLFiRCeUPFn8',
    appId: '1:954551225019:web:00000000000000000000',
    messagingSenderId: '954551225019',
    projectId: 'pulse-bccf8',
    authDomain: 'pulse-bccf8.firebaseapp.com',
    storageBucket: 'pulse-bccf8.firebasestorage.app',
  );
}
