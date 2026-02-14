import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'register_page.dart';
import 'screens/dashboard_page.dart';

/// 🔤 LANGUAGE CONTROLLER (WITH FIREBASE)
class LanguageController extends ChangeNotifier {
  Locale _locale = const Locale('en');

  Locale get locale => _locale;

  final _auth = FirebaseAuth.instance;
  final _firestore = FirebaseFirestore.instance;

  /// 🔹 Load language from Firebase
  Future<void> loadLanguageFromFirebase() async {
    final user = _auth.currentUser;
    if (user == null) return;

    final doc =
    await _firestore.collection('users').doc(user.uid).get();

    if (doc.exists && doc.data()!.containsKey('language')) {
      _locale = Locale(doc['language']);
      notifyListeners();
    }
  }

  /// 🔹 Set English + save
  Future<void> setEnglish() async {
    _locale = const Locale('en');
    notifyListeners();
    await _saveLanguage('en');
  }

  /// 🔹 Set Hindi + save
  Future<void> setHindi() async {
    _locale = const Locale('hi');
    notifyListeners();
    await _saveLanguage('hi');
  }

  Future<void> _saveLanguage(String lang) async {
    final user = _auth.currentUser;
    if (user == null) return;

    await _firestore.collection('users').doc(user.uid).set(
      {'language': lang},
      SetOptions(merge: true),
    );
  }
}

final LanguageController languageController = LanguageController();

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: languageController,
      builder: (context, _) {
        // 🔥 LOAD LANGUAGE ON APP START
        //languageController.loadLanguageFromFirebase();

        return MaterialApp(
          title: 'She_ield',
          debugShowCheckedModeBanner: false,

          /// 🌍 LANGUAGE SUPPORT
          locale: languageController.locale,
          supportedLocales: const [
            Locale('en'),
            Locale('hi'),
          ],
          localizationsDelegates: const [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],

          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
          ),
          home: const SheShieldSplash(),
        );
      },
    );
  }
}

class SheShieldSplash extends StatefulWidget {
  const SheShieldSplash({super.key});

  @override
  State<SheShieldSplash> createState() => _SheShieldSplashState();
}

class _SheShieldSplashState extends State<SheShieldSplash> {
  bool isOpened = false;

  void checkAuthAndNavigate() {
    if (!mounted) return;

    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const DashboardPage()),
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const RegisterPage()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isHindi = languageController.locale.languageCode == 'hi';

    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              isHindi ? "स्वागत है" : "Welcome",
              style: const TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
            GestureDetector(
              onTap: () {
                setState(() => isOpened = true);
                Future.delayed(const Duration(seconds: 3), () {
                  checkAuthAndNavigate();
                });
              },
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 1000),
                child: isOpened
                    ? Image.asset(
                  'assets/open_shell_with_woman.jpeg',
                  key: const ValueKey(1),
                  height: 350,
                )
                    : Image.asset(
                  'assets/closed_shell.jpeg',
                  key: const ValueKey(2),
                  height: 350,
                ),
              ),
            ),
            if (isOpened) ...[
              const SizedBox(height: 12),
              const Text(
                "She_ield",
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              ),
              Text(
                isHindi
                    ? "आपकी सुरक्षा, हमारी प्राथमिकता"
                    : "Your Safety, Our Priority",
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Colors.green,
                ),
              ),
            ]
          ],
        ),
      ),
    );
  }
}


