import 'dart:convert';
import 'package:http/http.dart' as http;

class SamsaraProxyClient {
  SamsaraProxyClient({
    String? baseUrl,
    this.authTokenProvider,
  }) : baseUrl = (baseUrl != null && baseUrl.isNotEmpty)
            ? baseUrl
            : const String.fromEnvironment(
                'SAMSARA_PROXY_URL',
                defaultValue: 'https://backend-ssci.onrender.com',
              );

  final String baseUrl;
  final Future<String?> Function()? authTokenProvider;

  Future<Map<String, dynamic>> getJson(String path) async {
    final token = await authTokenProvider?.call();
    final uri = Uri.parse('$baseUrl$path');
    final res = await http.get(
      uri,
      headers: {
        'Accept': 'application/json',
        if (token != null && token.isNotEmpty) 'Authorization': 'Bearer $token',
      },
    );
    if (res.statusCode < 200 || res.statusCode >= 300) {
      throw Exception('Samsara proxy ${res.statusCode}: ${res.body}');
    }
    return jsonDecode(res.body) as Map<String, dynamic>;
  }
}
