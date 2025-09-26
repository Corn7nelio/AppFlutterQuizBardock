// lib/screens/questions_screen.dart
import 'package:flutter/material.dart';
import '../services/api_service.dart';

class QuestionsScreen extends StatefulWidget {
  final Map user;
  final int themeId;
  const QuestionsScreen({super.key, required this.user, required this.themeId});

  @override
  State<QuestionsScreen> createState() => _QuestionsScreenState();
}

class _QuestionsScreenState extends State<QuestionsScreen> {
  final ApiService api = ApiService();
  List questions = [];
  Map<int, int> selectedOptions = {};

  @override
  void initState() {
    super.initState();
    loadQuestions();
  }

  void loadQuestions() async {
    final result = await api.getQuestions(widget.themeId);
    setState(() => questions = result);
  }

  void submitAnswers() async {
    for (var entry in selectedOptions.entries) {
      await api.submitAnswer(widget.user['id'], entry.key, entry.value);
    }
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Réponses enregistrées')),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Questions',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: questions.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: questions.length,
              separatorBuilder: (_, __) => const SizedBox(height: 16),
              itemBuilder: (context, index) {
                final q = questions[index];
                final qId = q['id'];
                return Card(
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          q['content'],
                          style: Theme.of(context)
                              .textTheme
                              .titleMedium
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 12),
                        ...q['options'].map<Widget>((opt) {
                          return RadioListTile<int>(
                            value: opt['id'],
                            groupValue: selectedOptions[qId],
                            onChanged: (val) {
                              setState(() => selectedOptions[qId] = val!);
                            },
                            title: Text(opt['text']),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          );
                        }).toList(),
                      ],
                    ),
                  ),
                );
              },
            ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: selectedOptions.isEmpty ? null : submitAnswers,
            icon: const Icon(Icons.check),
            label: const Text("Valider mes réponses"),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
              textStyle: const TextStyle(fontSize: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
