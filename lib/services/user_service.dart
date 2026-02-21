import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:peticiones_post/models/user_model.dart';

class UserService {
  final String baseUrl = 'http://localhost:3000';

  Future<List<User>> getUsers() async {
    final response = await http.get(Uri.parse('$baseUrl/users'));
    if (response.statusCode == 200) {
      final decodedData = jsonDecode(response.body);

      // Handle both { "data": [...] } and [...] formats
      final List list = (decodedData is Map && decodedData.containsKey('data'))
          ? decodedData['data']
          : (decodedData is List ? decodedData : []);

      return list.map((e) => User.fromJson(e)).toList();
    } else {
      throw Exception('Error al cargar los usuarios');
    }
  }

  Future<User> createUser(User user) async {
    final response = await http.post(
      Uri.parse('$baseUrl/users'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(user.toJson()),
    );

    if (response.statusCode == 201 || response.statusCode == 200) {
      final decodedData = jsonDecode(response.body);
      // Sometimes APIs return the new object inside a "data" key as well
      final userJson = (decodedData is Map && decodedData.containsKey('data'))
          ? decodedData['data']
          : decodedData;
      return User.fromJson(userJson);
    } else {
      throw Exception('Error al crear el usuario');
    }
  }
}
