class CategoryModel {
  String? categoryName;
  String? categoryImage;

  CategoryModel({
    this.categoryName,
    this.categoryImage,
  });
}

class NewsModel {
  final String title;
  final String urlToImage;
  final String description;
  final String author;
  final String publishedAt;
  final String content;

  NewsModel({
    required this.title,
    required this.urlToImage,
    required this.description,
    required this.author,
    required this.publishedAt,
    required this.content,
  });
}

// class NewsModel {
//   String? title;
//   String? description;
//   String? urlToImage;
//   String? author;
//   String? publishedAt;
//   String? content;

//   NewsModel({
//     this.title,
//     this.description,
//     this.urlToImage,
//     this.author,
//     this.publishedAt,
//     this.content,
//   });
// }
