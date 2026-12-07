import 'package:dio/dio.dart';
import 'package:flutter_app_stockify/controller/login_controller.dart';
import 'package:flutter_app_stockify/core/helpers/network/network_helper.dart';
import 'package:flutter_app_stockify/model/login_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('sends credentials to login and keeps the returned token', () async {
    final networkHelper = _FakeNetworkHelper(
      Response<dynamic>(
        requestOptions: RequestOptions(path: 'login'),
        statusCode: 200,
        data: {
          'status_code': 200,
          'message': 'Login successful',
          'data': {'token': 'sample-token'},
        },
      ),
    );
    final controller = LoginController(networkHelper: networkHelper);

    final error = await controller.login(
      const LoginModel(
        emailOrUsername: 'john@example.com',
        password: 'password',
      ),
    );

    expect(error, isNull);
    expect(networkHelper.requestedPath, 'login');
    expect(networkHelper.requestBody, {
      'email': 'john@example.com',
      'password': 'password',
    });
    expect(controller.authToken, 'sample-token');
  });

  test('returns the API message when credentials are rejected', () async {
    final controller = LoginController(
      networkHelper: _FakeNetworkHelper(
        Response<dynamic>(
          requestOptions: RequestOptions(path: 'login'),
          statusCode: 200,
          data: {'status_code': 401, 'message': 'Invalid credentials'},
        ),
      ),
    );

    final error = await controller.login(
      const LoginModel(
        emailOrUsername: 'john@example.com',
        password: 'password',
      ),
    );

    expect(error, 'Invalid credentials');
    expect(controller.authToken, isNull);
  });
}

class _FakeNetworkHelper extends NetworkHelper {
  _FakeNetworkHelper(this.response);

  final Response<dynamic> response;
  String? requestedPath;
  Map<String, dynamic>? requestBody;

  @override
  Future<Response<dynamic>> postData({
    required String path,
    required Map<String, dynamic> body,
  }) async {
    requestedPath = path;
    requestBody = body;
    return response;
  }
}
