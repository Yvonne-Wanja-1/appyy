import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class ApiService {
  // 🔥 Change baseUrl depending on where you're running
  // Android emulator: http://10.0.2.2:4000
  // Web/Windows: http://localhost:4000
  static const String baseUrl = 'http://10.0.2.2:4000';

  final _storage = const FlutterSecureStorage();

  Future<void> saveToken(String token) async {
    await _storage.write(key: 'token', value: token);
  }

  Future<String?> getToken() async {
    return _storage.read(key: 'token');
  }

  Future<void> logout() async {
    await _storage.delete(key: 'token');
  }

  Future<Map<String, dynamic>> signup(String email, String password) async {
    final res = await http.post(
      Uri.parse('$baseUrl/auth/signup'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email, 'password': password}),
    );

    final data = jsonDecode(res.body);
    if (res.statusCode >= 400) throw Exception(data['error'] ?? 'Signup failed');
    return data;
  }

  Future<Map<String, dynamic>> login(String email, String password) async {
    final res = await http.post(
      Uri.parse('$baseUrl/auth/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email, 'password': password}),
    );

    final data = jsonDecode(res.body);
    if (res.statusCode >= 400) throw Exception(data['error'] ?? 'Login failed');

    final token = data['token'];
    await saveToken(token);
    return data;
  }

  Future<List<dynamic>> getNotes() async {
    final token = await getToken();
    if (token == null) throw Exception('Not logged in');

    final res = await http.get(
      Uri.parse('$baseUrl/notes'),
      headers: {'Authorization': 'Bearer $token'},
    );

    final data = jsonDecode(res.body);
    if (res.statusCode >= 400) throw Exception(data['error'] ?? 'Fetch notes failed');

    return data['notes'];
  }

  Future<Map<String, dynamic>> createNote(String title, String body) async {
    final token = await getToken();
    if (token == null) throw Exception('Not logged in');

    final res = await http.post(
      Uri.parse('$baseUrl/notes'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode({'title': title, 'body': body}),
    );

    final data = jsonDecode(res.body);
    if (res.statusCode >= 400) throw Exception(data['error'] ?? 'Create note failed');

    return data['note'];
  }
}