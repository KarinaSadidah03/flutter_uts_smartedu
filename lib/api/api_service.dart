import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/model_pegawai.dart';

class ApiService {
  static const String baseUrl = 'http://10.234.74.222:8087';

  // ======================= GET Pegawai =======================
  static Future<List<ModelPegawai>> getPegawai() async {
    try {
      final response = await http
          .get(Uri.parse('$baseUrl/getpegawai.php'))
          .timeout(const Duration(seconds: 10));

      print('Response GET Pegawai: ${response.body}');

      final data = jsonDecode(response.body);

      if (data['isSuccess'] == true) {
        return (data['data'] as List)
            .map((e) => ModelPegawai.fromJson(e))
            .toList();
      } else {
        throw Exception(data['message'] ?? 'Gagal mengambil data pegawai');
      }
    } catch (e) {
      throw Exception('Gagal terhubung ke server: $e');
    }
  }

  // ======================= ADD Pegawai =======================
  static Future<Map<String, dynamic>> addPegawai({
    required String name,
    required String position,
    String phone = '',
    String email = '',
    String address = '',
  }) async {
    final url = Uri.parse('$baseUrl/addpegawai.php');

    try {
      final response = await http
          .post(
            url,
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({
              'name': name,
              'position': position,
              'phone': phone,
              'email': email,
              'address': address,
            }),
          )
          .timeout(const Duration(seconds: 10));

      print('Response ADD Pegawai: ${response.body}');
      return jsonDecode(response.body);
    } catch (e) {
      return {'isSuccess': false, 'message': 'Gagal terhubung ke server: $e'};
    }
  }

  // ======================= EDIT Pegawai =======================
  static Future<Map<String, dynamic>> editPegawai({
    required int id,
    required String name,
    required String position,
    String phone = '',
    String email = '',
    String address = '',
  }) async {
    final url = Uri.parse('$baseUrl/editpegawai.php');

    try {
      final response = await http
          .put(
            url,
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({
              'id': id,
              'name': name,
              'position': position,
              'phone': phone,
              'email': email,
              'address': address,
            }),
          )
          .timeout(const Duration(seconds: 10));

      print('Response EDIT Pegawai: ${response.body}');
      return jsonDecode(response.body);
    } catch (e) {
      return {'isSuccess': false, 'message': 'Gagal terhubung ke server: $e'};
    }
  }

  // ======================= DELETE Pegawai =======================
  static Future<Map<String, dynamic>> deletePegawai(int id) async {
    final url = Uri.parse('$baseUrl/deletepegawai.php');

    try {
      final response = await http
          .delete(
            url,
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({'id': id}),
          )
          .timeout(const Duration(seconds: 10));

      print('Response DELETE Pegawai: ${response.body}');
      return jsonDecode(response.body);
    } catch (e) {
      return {'isSuccess': false, 'message': 'Gagal terhubung ke server: $e'};
    }
  }
}
