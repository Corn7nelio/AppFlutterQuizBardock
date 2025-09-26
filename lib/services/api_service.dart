import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  final String baseUrl = 'http://localhost:8000/api'; // localhost pour émulateur Android

  Future<Map<String, dynamic>> login(String email) async {
    final response = await http.post(
      Uri.parse('$baseUrl/login'),
      body: {'email': email},
    );
    return jsonDecode(response.body);
  }

  Future<Map<String, dynamic>> updateUser(int id, String name, String email) async {
    final response = await http.put(
      Uri.parse('$baseUrl/user/$id'),
      body: {'name': name, 'email': email},
    );
    return jsonDecode(response.body);
  }

  Future<List<dynamic>> getPhases() async {
    final response = await http.get(Uri.parse('$baseUrl/phases'));
    return jsonDecode(response.body);
  }

  Future<List<dynamic>> getThemes(int phaseId) async {
    final response = await http.get(Uri.parse('$baseUrl/phases/$phaseId/themes'));
    return jsonDecode(response.body);
  }

  Future<List<dynamic>> getQuestions(int themeId) async {
    final response = await http.get(Uri.parse('$baseUrl/themes/$themeId/questions'));
    return jsonDecode(response.body);
  }

  Future<Map<String, dynamic>> submitAnswer(int userId, int questionId, int optionId) async {
    final response = await http.post(
      Uri.parse('$baseUrl/answers'),
      body: {
        'user_id': userId.toString(),
        'question_id': questionId.toString(),
        'option_id': optionId.toString(),
      },
    );
    return jsonDecode(response.body);
  }

  Future<List<dynamic>> getStats(int userId) async {
    final response = await http.get(Uri.parse('$baseUrl/user/$userId/stats'));
    return jsonDecode(response.body);
  }
}