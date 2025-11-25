import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'screens/onboarding1.dart';
import 'screens/onboarding2.dart';
import 'screens/onboarding3.dart';
import 'screens/login_screen.dart';
import 'screens/login_error.dart';
import 'screens/login_filled.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'KaBar',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      // use initialRoute and named routes everywhere
      initialRoute: '/splash',
      routes: {
        '/splash': (_) => SplashScreen(),
        '/on1': (_) => Onboarding1(),
        '/on2': (_) => Onboarding2(),
        '/on3': (_) => Onboarding3(),
        '/login': (_) => LoginScreen(),
        '/login-error': (_) => LoginErrorScreen(),
        '/login-filled': (_) => LoginFilledScreen(),
      },
    );
  }
}
