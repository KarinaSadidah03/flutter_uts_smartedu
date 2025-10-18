import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiAuth {
  static const String baseUrl = 'http://10.234.74.222:8087';

  /// Login user
  static Future<Map<String, dynamic>> login(
    String username,
    String password,
  ) async {
    final url = Uri.parse('$baseUrl/login.php');

    try {
      print('Request login: username=$username, password=$password');

      final response = await http
          .post(
            url,
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({'username': username, 'password': password}),
          )
          .timeout(const Duration(seconds: 10));

      print('Response login: ${response.body}');

      if (response.statusCode == 200) {
        return jsonDecode(response.body) as Map<String, dynamic>;
      } else {
        return {
          'isSuccess': false,
          'message': 'Server error: ${response.statusCode}',
        };
      }
    } catch (e) {
      return {'isSuccess': false, 'message': 'Gagal terhubung ke server: $e'};
    }
  }

  /// Register user
  static Future<Map<String, dynamic>> register(
    String username,
    String email,
    String password,
    String fullname,
  ) async {
    final url = Uri.parse('$baseUrl/register.php');

    try {
      print(
        'Request register: username=$username, email=$email, fullname=$fullname',
      );

      final response = await http
          .post(
            url,
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({
              'username': username,
              'email': email,
              'password': password,
              'fullname': fullname,
            }),
          )
          .timeout(const Duration(seconds: 10));

      print('Response register: ${response.body}');

      if (response.statusCode == 200) {
        return jsonDecode(response.body) as Map<String, dynamic>;
      } else {
        return {
          'isSuccess': false,
          'message': 'Server error: ${response.statusCode}',
        };
      }
    } catch (e) {
      return {'isSuccess': false, 'message': 'Gagal terhubung ke server: $e'};
    }
  }
}
