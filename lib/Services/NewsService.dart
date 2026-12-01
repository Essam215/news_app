import 'package:dio/dio.dart';
import 'package:news_app/Models/NewsModel.dart';

class NewsService {
  static Dio dio = Dio();
  static String apiKey = '83fd82f0603846f2bc3140520231703';

  static Future<List<NewsModel>> getNews({required String category}) async {
    final String url =
        'https://newsapi.org/v2/top-headlines?country=us&category=$category&apiKey=$apiKey';
    try {
      Response response = await dio.get(url);
      List articles = response.data['articles'];
      return articles.map((article) => NewsModel.fromJson(article)).toList();
    } catch (e) {
      throw Exception(e);
    }
  }
}
