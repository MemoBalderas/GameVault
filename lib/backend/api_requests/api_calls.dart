import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/foundation.dart';

import '/flutter_flow/flutter_flow_util.dart';
import 'api_manager.dart';

export 'api_manager.dart' show ApiCallResponse;

const _kPrivateApiFunctionName = 'ffPrivateApiCall';

class GetGamesCall {
  static Future<ApiCallResponse> call({
    String? apiKey = '',
    int? numeroDePagina,
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'GetGames',
      apiUrl: 'https://api.rawg.io/api/games',
      callType: ApiCallType.GET,
      headers: {},
      params: {
        'key': apiKey,
        'page': numeroDePagina,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static List<int>? gameId(dynamic response) => (getJsonField(
        response,
        r'''$.results[:].id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  static List<String>? gameName(dynamic response) => (getJsonField(
        response,
        r'''$.results[:].name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<String>? gameImage(dynamic response) => (getJsonField(
        response,
        r'''$.results[:].background_image''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class GetGameDetailsCall {
  static Future<ApiCallResponse> call({
    String? id = '',
    String? apiKey = '',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'GetGameDetails',
      apiUrl: 'https://api.rawg.io/api/games/${id}',
      callType: ApiCallType.GET,
      headers: {},
      params: {
        'key': apiKey,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static String? gameName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.name''',
      ));
  static String? gameImage(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.background_image''',
      ));
  static String? gameDesc(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.description_raw''',
      ));
}

class ApiPagingParams {
  int nextPageNumber = 0;
  int numItems = 0;
  dynamic lastResponse;

  ApiPagingParams({
    required this.nextPageNumber,
    required this.numItems,
    required this.lastResponse,
  });

  @override
  String toString() =>
      'PagingParams(nextPageNumber: $nextPageNumber, numItems: $numItems, lastResponse: $lastResponse,)';
}

String _toEncodable(dynamic item) {
  if (item is DocumentReference) {
    return item.path;
  }
  return item;
}

String _serializeList(List? list) {
  list ??= <String>[];
  try {
    return json.encode(list, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("List serialization failed. Returning empty list.");
    }
    return '[]';
  }
}

String _serializeJson(dynamic jsonVar, [bool isList = false]) {
  jsonVar ??= (isList ? [] : {});
  try {
    return json.encode(jsonVar, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("Json serialization failed. Returning empty json.");
    }
    return isList ? '[]' : '{}';
  }
}
