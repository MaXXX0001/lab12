import 'package:dio/dio.dart';

class ApiService {
  final Dio _dio = Dio();

  final String baseUrl = 'https://prikol.requestcatcher.com';

  Future<void> sendLogin(String login, String password) async {
    await _dio.post(
      '$baseUrl/login',
      data: {
        'login': login,
        'password': password,
      },
    );
  }

  Future<void> sendSignup({
    required String name,
    required String login,
    required String email,
    required String password,
  }) async {
    await _dio.post(
      '$baseUrl/signup',
      data: {
        'name': name,
        'login': login,
        'email': email,
        'password': password,
      },
    );
  }

  Future<void> sendReset(String loginOrEmail) async {
    await _dio.post(
      '$baseUrl/reset',
      data: {
        'login_or_email': loginOrEmail,
      },
    );
  }
}
