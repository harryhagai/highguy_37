import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/article.dart';

class NewsService {
  // Using NewsData.io API with your API key
  final String apiKey = 'pub_9aa65233e5dc4d8fb1fa6a591e4d3bad';
  final String baseUrl = 'https://newsdata.io/api/1/latest';

  Future<List<Article>> fetchNews() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl?apikey=$apiKey'));

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        final articles = jsonData['results'] as List;
        return articles.map((article) => Article.fromJson(article)).toList();
      } else {
        throw Exception('Failed to load news: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching news: $e');
    }
  }
}
