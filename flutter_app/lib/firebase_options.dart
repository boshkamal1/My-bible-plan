import 'package:firebase_core/firebase_core.dart';

/// Web Firebase settings are supplied at build time so the public config can
/// be generated from the Firebase console without committing account data.
class DefaultFirebaseOptions {
  static const ios = FirebaseOptions(
    apiKey: 'AIzaSyAr7gM8HXfWBrjDbdwiXXyaNb8WN_2trAI',
    appId: '1:765669491597:ios:dfd8666519fa4c30be73c4',
    messagingSenderId: '765669491597',
    projectId: 'bible-plan-boshkamal-20261101',
    storageBucket: 'bible-plan-boshkamal-20261101.firebasestorage.app',
    iosBundleId: 'com.beshoy.bibleJourney',
    iosClientId:
        '765669491597-feueiock6f8v4kjutf8gubh3peae4odt.apps.googleusercontent.com',
  );

  static FirebaseOptions get web {
    return const FirebaseOptions(
      apiKey: 'AIzaSyANy9P2Kw26eAx74NUSaiW1iWlndJv_ZDk',
      appId: '1:765669491597:web:af8d38bce20479fabe73c4',
      messagingSenderId: '765669491597',
      projectId: 'bible-plan-boshkamal-20261101',
      authDomain: 'bible-plan-boshkamal-20261101.firebaseapp.com',
      storageBucket: 'bible-plan-boshkamal-20261101.firebasestorage.app',
    );
  }
}
