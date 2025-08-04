import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:quizify/screens/login_screen.dart';
import 'package:quizify/screens/signup_screen.dart';
import 'package:quizify/screens/home_screen.dart';
import 'package:quizify/screens/quiz_screen.dart';
import 'package:quizify/screens/result_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const QuizifyApp());
}

class DefaultFirebaseOptions {
  static var currentPlatform;
}

class QuizifyApp extends StatelessWidget {
  const QuizifyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Quizify',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      initialRoute: '/login',
      routes: {
        '/login': (_) => const LoginScreen(),
        '/signup': (_) => const SignupScreen(),
        '/home': (_) => const HomeScreen(),
        '/quiz': (_) => const QuizScreen(),
        '/result': (_) => const ResultScreen(),
      },
    );
  }
}
