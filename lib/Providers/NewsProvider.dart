import 'package:flutter/material.dart';
import 'package:news_app/Models/NewsModel.dart';
import 'package:news_app/Services/NewsService.dart';

class NewsProvider extends ChangeNotifier {
  List<NewsModel> news = [];

  Future<void> fetchNews({required String category}) async {
    news = await NewsService.getNews(category: category);

    notifyListeners();
  }
}