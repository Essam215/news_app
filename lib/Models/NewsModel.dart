class NewsModel {
  final String title;
  final String description;
  final String urlToImage;
  final String author;

  NewsModel({
    required this.title,
    required this.description,
    required this.urlToImage,
    required this.author,
  });
  factory NewsModel.fromJson(Map<String, dynamic> json) {
    return NewsModel(
      title: json['title'],
      description: json['description'],
      urlToImage: json['urlToImage'],
      author: json['author'],
    );
  }
}
