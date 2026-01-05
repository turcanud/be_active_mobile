import 'dart:io';

import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:package_info_plus/package_info_plus.dart';

@lazySingleton
class HeadersInterceptor extends InterceptorsWrapper {
  String? appVersion;
  String? language;

  HeadersInterceptor();

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    if (appVersion == null) {
      var platformVersion = await PackageInfo.fromPlatform();
      appVersion = platformVersion.version;
    }

    options.headers['Accept-Language'] = 'ro';
    options.headers['app-platform'] = Platform.isAndroid
        ? "Android"
        : Platform.isIOS
        ? "iOS"
        : "";
    options.headers['APP-VERSION'] = appVersion;
    return handler.next(options);
  }
}
