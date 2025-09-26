import 'package:flutter/material.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'screens/edit_user_screen.dart';
import 'screens/register_screen.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Quiz App',
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginScreen(),
        '/stats': (context) {
          final user = ModalRoute.of(context)!.settings.arguments as Map;
          return HomeScreen(user: user);
        },
        '/edit': (context) {
          final user = ModalRoute.of(context)!.settings.arguments as Map;
          return EditUserScreen(user: user);
        },
        '/register': (context) {
          final user = ModalRoute.of(context)!.settings.arguments as Map;
          return RegisterScreen(user: user);
        },
      },
    );
  }
}
