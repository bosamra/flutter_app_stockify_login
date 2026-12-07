import 'package:flutter_app_stockify/model/login_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('LoginModel', () {
    test('serializes credentials using the API field names', () {
      const model = LoginModel(
        emailOrUsername: '  john@example.com ',
        password: 'password',
      );

      expect(model.toJson(), {
        'email': 'john@example.com',
        'password': 'password',
      });
    });
  });

  group('LoginResponse', () {
    test('parses the status, message, and token response', () {
      final response = LoginResponse.fromJson({
        'status_code': 200,
        'message': 'Login successful',
        'data': {'token': 'sample-token'},
      });

      expect(response.statusCode, 200);
      expect(response.message, 'Login successful');
      expect(response.token, 'sample-token');
    });
  });
}
