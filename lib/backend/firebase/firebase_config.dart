import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyCc9IhvSIJGijYgxGmdJC2_bqY9JP6Va2M",
            authDomain: "gamevault-cf3f7.firebaseapp.com",
            projectId: "gamevault-cf3f7",
            storageBucket: "gamevault-cf3f7.firebasestorage.app",
            messagingSenderId: "638116828211",
            appId: "1:638116828211:web:c024ed7de0314c1444bf46"));
  } else {
    await Firebase.initializeApp();
  }
}
