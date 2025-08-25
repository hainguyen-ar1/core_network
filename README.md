# flutter.3s.network

Package Flutter toàn diện để xử lý networking, bao gồm quản lý kết nối, xử lý lỗi HTTP, và debugging tools.

## Tính năng chính

- **Connectivity Management**: Quản lý trạng thái kết nối mạng và internet real-time
- **Error Handling**: Xử lý và phân loại lỗi HTTP một cách có hệ thống
- **Proxy Support**: Hỗ trợ proxy cho development và testing
- **Debug Tools**: Tích hợp Stetho để inspect network traffic
- **Exception Classes**: Các exception classes tùy chỉnh cho từng loại lỗi

## Cài đặt

Thêm dependency vào `pubspec.yaml`:

```yaml
dependencies:
  com_network: ^0.0.1
```

## Sử dụng

### 1. Khởi tạo Stetho (chỉ cho development)

```dart
import 'package:com_network/stetho/stetho.dart';

void main() {
  Stetho.initialize(); // Chỉ enable trong dev version
  runApp(MyApp());
}
```

### 2. Sử dụng ConnectivityUtil

```dart
import 'package:com_network/connectivity_util.dart';

// Kiểm tra trạng thái kết nối
final connectivityUtil = ConnectivityUtil.getInstance();
bool hasConnection = await connectivityUtil.hasInternetInternetConnection();

// Lắng nghe thay đổi trạng thái kết nối
connectivityUtil.connectionChange.listen((hasConnection) {
  print('Kết nối internet: $hasConnection');
});
```

### 3. Sử dụng DioErrorInterceptors

```dart
import 'package:com_network/dio_error_interceptor.dart';
import 'package:dio/dio.dart';

final dio = Dio();
dio.interceptors.add(DioErrorInterceptors());

// Các exception sẽ được tự động xử lý và phân loại
try {
  final response = await dio.get('/api/data');
} catch (e) {
  if (e is BadRequestException) {
    print('Lỗi request: ${e.errorMessage}');
  } else if (e is NoInternetConnectionException) {
    print('Không có kết nối internet');
  }
}
```

### 4. Sử dụng HttpProxyAdapter

```dart
import 'package:com_network/dio_proxy.dart';

final dio = Dio();
dio.httpClientAdapter = HttpProxyAdapter(
  ipAddr: 'localhost',
  port: 8888,
);
```

## Cấu trúc Package

```
lib/
├── network.dart                 # Main export file
├── src/
│   ├── connectivity_util.dart   # Quản lý kết nối mạng
│   ├── dio_error_interceptor.dart # Xử lý lỗi HTTP
│   └── dio_proxy.dart          # Hỗ trợ proxy
└── stetho/                     # Debug tools
    ├── stetho.dart
    ├── http_client.dart
    ├── http_overrides.dart
    └── ...
```

## Dependencies

- `dio`: HTTP client chính
- `connectivity_plus`: Kiểm tra trạng thái kết nối
- `internet_connection_checker`: Xác nhận kết nối internet
- `dio_cache_interceptor`: Hỗ trợ caching

## Exception Classes

Package cung cấp các exception classes tùy chỉnh:

- `BadRequestException` (400)
- `UnauthorizedException` (401, 403)
- `NotFoundException` (404)
- `ConflictException` (409)
- `InternalServerErrorException` (500)
- `ServerUnderMaintainErrorException` (503)
- `DeadlineExceededException` (Timeout)
- `NoInternetConnectionException` (Không có internet)
- `OtherException` (Lỗi khác)

## Use Cases

- Ứng dụng cần xử lý network errors một cách có hệ thống
- Cần monitoring trạng thái kết nối real-time
- Development và debugging network requests
- Cần proxy support cho testing
- Ứng dụng enterprise cần networking robust

## Lưu ý

- Stetho chỉ hoạt động trên Android
- Chỉ enable Stetho trong development version
- Package sử dụng pattern Singleton cho ConnectivityUtil
- Tất cả network errors được tự động intercept và xử lý

## Đóng góp

Package này được thiết kế để cung cấp giải pháp networking hoàn chỉnh cho Flutter apps. Mọi đóng góp đều được chào đón!
