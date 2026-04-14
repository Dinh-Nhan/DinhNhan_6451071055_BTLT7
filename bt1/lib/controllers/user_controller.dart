import 'package:bt1/models/user.dart';
import 'package:flutter/foundation.dart';

import '../repositories/user_repository.dart';

class UserController extends ChangeNotifier {
  final UserRepository _repository;

  UserController({UserRepository? repository}) : _repository = repository ?? UserRepository();

  List<UserModel> _users = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<UserModel> get users => _users;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> loadUsers() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _users = await _repository.fetchUsers();
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
