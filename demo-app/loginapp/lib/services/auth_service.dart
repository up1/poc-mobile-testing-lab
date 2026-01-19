import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user_model.dart';

class AuthResult {
  final UserModel? user;
  final String? error;
  final bool isSuccess;

  AuthResult({this.user, this.error, required this.isSuccess});

  factory AuthResult.success(UserModel user) {
    return AuthResult(user: user, isSuccess: true);
  }

  factory AuthResult.failure(String error) {
    return AuthResult(error: error, isSuccess: false);
  }
}

class AuthService {
  static const String _baseUrl = 'https://dummyjson.com';

  final http.Client _client;

  AuthService({http.Client? client}) : _client = client ?? http.Client();

  Future<AuthResult> login(String username, String password) async {
    try {
      final response = await _client.post(
        Uri.parse('$_baseUrl/auth/login'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'username': username,
          'password': password,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final user = UserModel.fromJson(data);
        return AuthResult.success(user);
      } else {
        return AuthResult.failure('Can not login to system');
      }
    } catch (e) {
      return AuthResult.failure('Can not login to system');
    }
  }
}
