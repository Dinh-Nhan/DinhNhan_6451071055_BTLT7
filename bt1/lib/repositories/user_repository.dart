import 'package:bt1/models/user.dart';

import '../services/user_service.dart';

class UserRepository {
  final UserService _userService;

  UserRepository({UserService? userService}) : _userService = userService ?? UserService();

  Future<List<UserModel>> fetchUsers() async {
    return await _userService.getUsers();
  }
}
