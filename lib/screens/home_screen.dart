import 'package:flutter/material.dart';
import 'phases_screen.dart';
import 'stats_screen.dart';
import 'manage_screen.dart';

class HomeScreen extends StatefulWidget {
  final Map user;
  const HomeScreen({super.key, required this.user});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final screens = [
      StatsScreen(user: widget.user),
      ManageScreen(user: widget.user),
      PhasesScreen(user: widget.user),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text('Bienvenue ${widget.user['name']}'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () {
              Navigator.pushNamed(context, '/edit', arguments: widget.user);
            },
          )
        ],
      ),
      body: screens[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) => setState(() => currentIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.bar_chart), label: 'Accueil'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Gérer'),
          BottomNavigationBarItem(icon: Icon(Icons.quiz), label: 'Quiz'),
        ],
      ),
    );
  }
}
