import 'package:dio/dio.dart';
import 'package:com_network/src/connectivity_util.dart';

class DioErrorInterceptors extends Interceptor {
  @override
  Future<void> onError(
      DioException err, ErrorInterceptorHandler handler) async {
    switch (err.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.connectionError:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return handler.next(DeadlineExceededException(err));
      case DioExceptionType.badResponse:
        switch (err.response?.statusCode) {
          case 400:
            return handler.next(BadRequestException(err));
          case 401:
            return handler.next(UnauthorizedException(err));
          case 403:
            return handler.next(UnauthorizedException(err));
          case 404:
            return handler.next(NotFoundException(err));
          case 409:
            return handler.next(ConflictException(err));
          case 500:
            return handler.next(InternalServerErrorException(err));
          case 503:
            return handler.next(ServerUnderMaintainErrorException(err));
        }
        break;
      case DioExceptionType.badCertificate:
      case DioExceptionType.cancel:
      case DioExceptionType.unknown:
        if (err.message?.contains('SocketException') == true) {
          return handler.next(DeadlineExceededException(err));
        }
        bool hasInternet = await ConnectivityUtil.getInstance()
            .hasInternetInternetConnection();
        if (!hasInternet) {
          return handler.next(NoInternetConnectionException(err));
        } else {
          return handler.next(OtherException(err));
        }
    }

    return handler.next(err); //<------ very important
  }
}

class BadRequestException extends DioException {
  BadRequestException(this.dioError)
      : super(
            requestOptions: dioError.requestOptions,
            type: dioError.type,
            response: dioError.response,
            error: dioError.error);
  final DioException dioError;

  @override
  String toString() {
    return 'Invalid request';
  }

  String get errorMessage {
    final errorString =
        (dioError.response?.data as Map?)?['message'] as String?;
    return errorString ?? toString();
  }
}

class ServerUnderMaintainErrorException extends DioException {
  ServerUnderMaintainErrorException(this.dioError)
      : super(
            requestOptions: dioError.requestOptions,
            type: dioError.type,
            response: dioError.response,
            error: dioError.error);
  final DioException dioError;
  @override
  String toString() {
    return 'Server under maintenance, please try again later.';
  }

  String get errorMessage {
    final errorString =
        (dioError.response?.data as Map?)?['message'] as String?;
    return errorString ?? toString();
  }
}

class InternalServerErrorException extends DioException {
  InternalServerErrorException(this.dioError)
      : super(
            requestOptions: dioError.requestOptions,
            type: dioError.type,
            response: dioError.response,
            error: dioError.error);
  final DioException dioError;
  @override
  String toString() {
    return 'Unknown error occurred, please try again later.';
  }

  String get errorMessage {
    final errorString =
        (dioError.response?.data as Map?)?['message'] as String?;
    return errorString ?? toString();
  }
}

class ConflictException extends DioException {
  ConflictException(this.dioError)
      : super(
            requestOptions: dioError.requestOptions,
            type: dioError.type,
            response: dioError.response,
            error: dioError.error);
  final DioException dioError;
  @override
  String toString() {
    return 'Conflict occurred';
  }

  String get errorMessage {
    final errorString =
        (dioError.response?.data as Map?)?['message'] as String?;
    return errorString ?? toString();
  }
}

class UnauthorizedException extends DioException {
  UnauthorizedException(this.dioError)
      : super(
            requestOptions: dioError.requestOptions,
            type: dioError.type,
            response: dioError.response,
            error: dioError.error);
  final DioException dioError;
  @override
  String toString() {
    return 'Access denied';
  }

  String get errorMessage {
    final errorString =
        (dioError.response?.data as Map?)?['message'] as String?;
    return errorString ?? toString();
  }
}

class NotFoundException extends DioException {
  NotFoundException(this.dioError)
      : super(
            requestOptions: dioError.requestOptions,
            type: dioError.type,
            response: dioError.response,
            error: dioError.error);
  final DioException dioError;
  @override
  String toString() {
    return 'The requested information could not be found';
  }

  String get errorMessage {
    final errorString =
        (dioError.response?.data as Map?)?['message'] as String?;
    return errorString ?? toString();
  }
}

class OtherException extends DioException {
  OtherException(this.dioError)
      : super(
            requestOptions: dioError.requestOptions,
            type: dioError.type,
            response: dioError.response,
            error: dioError.error);
  final DioException dioError;

  @override
  String toString() {
    return 'Something went wrong, please try again.';
  }
}

class DeadlineExceededException extends DioException {
  DeadlineExceededException(this.dioError)
      : super(
            requestOptions: dioError.requestOptions,
            type: dioError.type,
            response: dioError.response,
            error: dioError.error);
  final DioException dioError;

  @override
  String toString() {
    return 'The connection has timed out, please try again.';
  }
}

class NoInternetConnectionException extends DioException {
  NoInternetConnectionException(this.dioError)
      : super(
            requestOptions: dioError.requestOptions,
            type: dioError.type,
            response: dioError.response,
            error: dioError.error);
  final DioException dioError;
  @override
  String toString() {
    return 'No internet connection, please try again.';
  }
}
