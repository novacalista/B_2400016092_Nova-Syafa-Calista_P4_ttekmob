import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user_model.dart';

class ApiService {
  // URL MockAPI syafa_app
  static const String BASE_URL =
      'https://69ff07418c70b15fa3cafc73.mockapi.io/api/v1/:endpoint';
  static const String ENDPOINT = '/users';

  // GET - Ambil semua user
  static Future<List<UserModel>> getUsers() async {
    final response = await http.get(
      Uri.parse('$BASE_URL$ENDPOINT'),
    );
    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => UserModel.fromJson(json)).toList();
    } else {
      throw Exception('Gagal mengambil data: ${response.statusCode}');
    }
  }

  // POST - Tambah user baru
  static Future<UserModel> createUser(UserModel user) async {
    final response = await http.post(
      Uri.parse('$BASE_URL$ENDPOINT'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(user.toJson()),
    );
    if (response.statusCode == 201 || response.statusCode == 200) {
      return UserModel.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Gagal menambah user: ${response.statusCode}');
    }
  }

  // DELETE - Hapus user
  static Future<void> deleteUser(String id) async {
    final response = await http.delete(
      Uri.parse('$BASE_URL$ENDPOINT/$id'),
    );
    if (response.statusCode != 200) {
      throw Exception('Gagal menghapus user: ${response.statusCode}');
    }
  }
}