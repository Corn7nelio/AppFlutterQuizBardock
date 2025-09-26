
import 'package:flutter/material.dart';
import '../services/api_service.dart';
import 'themes_screen.dart';

class PhasesScreen extends StatefulWidget {
  final Map user;
  const PhasesScreen({super.key, required this.user});

  @override
  State<PhasesScreen> createState() => _PhasesScreenState();
}

class _PhasesScreenState extends State<PhasesScreen> {
  final ApiService api = ApiService();
  List phases = [];

  @override
  void initState() {
    super.initState();
    loadPhases();
  }

  void loadPhases() async {
    final result = await api.getPhases();
    setState(() => phases = result);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Phases du Quiz",
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: phases.isEmpty
            ? const Center(child: CircularProgressIndicator())
            : ListView.separated(
                itemCount: phases.length,
                separatorBuilder: (context, index) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final phase = phases[index];
                  return Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 2,
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                        vertical: 12,
                        horizontal: 16,
                      ),
                      leading: CircleAvatar(
                        radius: 24,
                        backgroundColor:
                            Theme.of(context).colorScheme.primary.withOpacity(0.1),
                        child: Icon(
                          Icons.flag,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                      ),
                      title: Text(
                        phase['title'],
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      subtitle: Text(
                        phase['description'],
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      trailing: Icon(
                        Icons.chevron_right,
                        color: Theme.of(context).iconTheme.color?.withOpacity(0.6),
                      ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => ThemesScreen(
                              user: widget.user,
                              phaseId: phase['id'],
                            ),
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
      ),
    );
  }
}
