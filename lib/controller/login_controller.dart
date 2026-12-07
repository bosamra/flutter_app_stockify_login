import 'package:dio/dio.dart';

import '../core/helpers/network/api_const.dart';
import '../core/helpers/network/network_helper.dart';
import '../model/login_model.dart';

class LoginController {
  LoginController({NetworkHelper? networkHelper})
    : _networkHelper = networkHelper ?? NetworkHelper();

  final NetworkHelper _networkHelper;

  String? authToken;

  /// Returns an error message if the input is invalid, or null if it is valid.
  String? validate(LoginModel model) {
    if (model.emailOrUsername.trim().isEmpty) {
      return 'Please enter your email.';
    }
    if (model.password.isEmpty) {
      return 'Please enter your password.';
    }
    if (model.password.length < 6) {
      return 'Password must be at least 6 characters.';
    }
    return null;
  }

  /// Returns null on success, or an error message on failure.
  Future<String?> login(LoginModel model) async {
    final validationError = validate(model);
    if (validationError != null) return validationError;

    authToken = null;
    try {
      final response = await _networkHelper.postData(
        path: ApiConst.login,
        body: model.toJson(),
      );
      final body = response.data;
      if (body is! Map<String, dynamic>) {
        return 'Invalid response from server. Please try again.';
      }

      final loginResponse = LoginResponse.fromJson(body);
      if (response.statusCode == 200 &&
          loginResponse.statusCode == 200 &&
          loginResponse.token != null &&
          loginResponse.token!.isNotEmpty) {
        authToken = loginResponse.token;
        return null;
      }

      return loginResponse.message ?? 'Login failed. Please try again.';
    } on DioException catch (error) {
      final responseBody = error.response?.data;
      if (responseBody is Map) {
        final message = responseBody['message'];
        if (message is String && message.isNotEmpty) return message;
      }

      if (error.type == DioExceptionType.connectionTimeout ||
          error.type == DioExceptionType.sendTimeout ||
          error.type == DioExceptionType.receiveTimeout) {
        return 'The server took too long to respond. Please try again.';
      }
      if (error.type == DioExceptionType.connectionError) {
        return 'Could not connect to the server. Check your internet connection.';
      }
      return 'Login failed. Please try again.';
    }
  }
}
