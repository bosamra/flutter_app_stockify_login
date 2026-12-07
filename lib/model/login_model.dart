class LoginModel {
  final String emailOrUsername;
  final String password;

  const LoginModel({required this.emailOrUsername, required this.password});

  Map<String, dynamic> toJson() => {
    'email': emailOrUsername.trim(),
    'password': password,
  };
}

class LoginResponse {
  final int? statusCode;
  final String? message;
  final String? token;

  const LoginResponse({this.statusCode, this.message, this.token});

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    final data = json['data'];
    final token = data is Map<String, dynamic> ? data['token'] : null;
    final statusCode = json['status_code'];

    return LoginResponse(
      statusCode: statusCode is int ? statusCode : int.tryParse('$statusCode'),
      message: json['message'] is String ? json['message'] as String : null,
      token: token is String ? token : null,
    );
  }
}
