import 'dart:io';

import 'package:dio/io.dart';

/// Dio HttpProxy Adapter 给通过网关的请求加上签名
/// [ipAddr] ip地址，默认是localhost
/// [port] 端口，默认是8888
///
class HttpProxyAdapter extends IOHttpClientAdapter {
  final String ipAddr;
  final int port;

  HttpProxyAdapter({this.ipAddr = 'localhost', this.port = 8888}) {
    onHttpClientCreate = (client) {
      var proxy = '$ipAddr:$port';
      client.findProxy = (url) {
        return 'PROXY $proxy';
      };

      client.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      return client;
    };
  }
}
