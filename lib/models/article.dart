class Article {
  final String title;
  final String description;
  final String urlToImage;
  final String source;
  final String publishedAt;

  Article({
    required this.title,
    required this.description,
    required this.urlToImage,
    required this.source,
    required this.publishedAt,
  });

  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      urlToImage: json['image_url'] ?? '',
      source: json['source_name'] ?? 'Unknown',
      publishedAt: json['pubDate'] ?? '',
    );
  }
}
