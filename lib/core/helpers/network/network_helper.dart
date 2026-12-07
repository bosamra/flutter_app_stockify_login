import 'package:dio/dio.dart';

import 'api_const.dart';

class NetworkHelper {
  NetworkHelper({Dio? dio})
    : _dio =
          dio ??
          Dio(
            BaseOptions(
              baseUrl: ApiConst.baseUrl,
              connectTimeout: const Duration(seconds: 15),
              receiveTimeout: const Duration(seconds: 15),
              headers: {
                'Content-Type': 'application/json',
                'Accept-Language': 'en',
              },
            ),
          );

  final Dio _dio;

  Future<Response<dynamic>> postData({
    required String path,
    required Map<String, dynamic> body,
  }) {
    return _dio.post<dynamic>(path, data: body);
  }
}
