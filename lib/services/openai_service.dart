import 'dart:convert';
import 'package:http/http.dart' as http;

class OpenAIService {
  static const _apiKey = 'YOUR-API-KEY';
  static const _endpoint = 'https://api.openai.com/v1/chat/completions';

  Future<String> sendMessage(String message) async {
    final endpointUri = Uri.parse(_endpoint);
    final requestHeaders = {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $_apiKey',
    };
    final requestBody = jsonEncode({
      "model": "gpt-4o-mini",
      "messages": [
        {"role": "system", "content": "You are a helpful chatbot."},
        {"role": "user", "content": message},
      ],
      "temperature": 0.7,
    });

    print(
      'Sending request to $_endpoint with headers: $requestHeaders and body: $requestBody',
    );

    final response = await http.post(
      endpointUri,
      headers: requestHeaders,
      body: requestBody,
    );

    print(
      'Response from $_endpoint: status code: ${response.statusCode}, body: ${response.body}',
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['choices'][0]['message']['content'];
    } else {
      throw Exception('OpenAI error: ${response.body}');
    }
  }
}
