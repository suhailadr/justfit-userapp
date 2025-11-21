import 'dart:developer';

import 'package:justfit_userapp/core/common/app_common_functions.dart';
import 'package:justfit_userapp/core/generic_repo/network_request.dart';
import 'package:justfit_userapp/core/utils/app_strings.dart';
import 'package:justfit_userapp/core/utils/app_urls.dart';

class GenericError {
  final String error;
  final int? errorCode;
  GenericError({
    required this.error,
    this.errorCode,
  });
}

class GenericReponse {
  GenericReponse({
    this.status,
    //this.statusCode,
  });

  String? status;

  factory GenericReponse.fromJson(Map<String, dynamic> json) => GenericReponse(
        status: json["status"],
      );
}

class UserRepository {
  static bool _scrollDirectionForward = true;

  static Future<dynamic> networkRequest({
    required String path,
    required dynamic responseModel,
    Map<String, String>? headers,
    Map<String, dynamic>? pathVariables, // Add pathVariables parameter
    Map<String, dynamic>? queryParams,
    String baseUrl = AppUrls.baseUrl,
    NetworkRequestType requestType = NetworkRequestType.GET,
    NetworkRequestBody jsonData = const NetworkRequestBody.empty(),
  }) async {
    final isInterNetConnected =
        await AppCommonFunctions.checkInternetAvailability();
    if (!isInterNetConnected) {
      return GenericError(error: AppStrings.noInternet);
    } else {
      dynamic finalResponse;
      try {
        final service = NetworkService(baseUrl: baseUrl);
        // Prepare the complete path by replacing path variables
        String completePath = path;
        if (pathVariables != null) {
          pathVariables.forEach((key, value) {
            completePath = completePath.replaceAll(":$key", value.toString());
          });
        }
        final request = NetworkRequest(
          type: requestType,
          path: completePath,
          data: jsonData,
          headers:
              headers ?? {"Authorization": "Bearer {hardcodedAccessToken}"},
          queryParams: queryParams,
        );
        log('EXECUTING REQUEST');
        final response = await service.execute(
          request,
          responseModel,
        );
        log('RESPONSE IS ${response.toString()}');
        await response.maybeWhen(
          ok: (authResponse) async {
            log('== SUCCESS IN REPO ==');
            finalResponse = authResponse;
            // Check if the scroll direction should be reversed
            if (_scrollDirectionForward &&
                authResponse is GenericReponse &&
                authResponse.status == 'end') {
              _scrollDirectionForward = false;
            } else if (!_scrollDirectionForward &&
                authResponse is GenericReponse &&
                authResponse.status == 'start') {
              _scrollDirectionForward = true;
            }
          },
          badRequest: (err) {
            finalResponse = GenericError(error: 'BAD REQUEST', errorCode: 400);
          },
          // Handle other cases similarly
          orElse: () {
            log('=== or else in repo ====##');
            finalResponse = GenericError(error: AppStrings.somethingWentWrong);
          },
        );
      } catch (e) {
        log('catch in USER repo #$e');
        finalResponse = GenericError(error: AppStrings.somethingWentWrong);
      }
      return finalResponse;
    }
  }
}
