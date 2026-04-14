import 'dart:convert';

import 'package:bt1/models/user.dart';
import 'package:bt1/utils/api_constants.dart';
import 'package:http/http.dart' as http;

class UserService {
  final http.Client _client;

  UserService({http.Client? client}) : _client = client ?? http.Client();

  Future<List<UserModel>> getUsers() async {
    final uri = Uri.parse('${ApiConstants.baseUrl}${ApiConstants.usersEndpoint}');
    final response = await _client.get(uri);

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => UserModel.fromJson(json)).toList();
    }

    throw Exception('Lỗi ${response.statusCode}: Không thể tải danh sách user');
  }
}
