import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/news_model.dart';

class NewsApi {
  List<NewsModel> dataStore = [];

  Future<void> getNews() async {
    Uri url = Uri.parse(
        "https://gnews.io/api/v4/search?q=example&lang=en&country=us&max=10&apikey=f67c5f9510bb0fe57ce4f438a799ea5c");

    var response = await http.get(url);
    var jsonData = jsonDecode(response.body);

    if (jsonData["articles"] != null) {
      jsonData["articles"].forEach((element) {
        if (element['image'] != null &&
            element['description'] != null &&
            element['publishedAt'] != null &&
            element['content'] != null) {
          NewsModel newsModel = NewsModel(
            title: element['title'],
            urlToImage: element['image'], // ✅ Changed from urlToImage
            description: element['description'],
            author: element['source']['name'], // ✅ author from source
            publishedAt: element['publishedAt'],
            content: element['content'],
          );
          dataStore.add(newsModel);
        }
      });
    }
  }
}

class CategoryNews {
  List<NewsModel> dataStore = [];

  Future<void> getNews(String category) async {
    Uri url = Uri.parse(
        "https://gnews.io/api/v4/search?q=$category&lang=en&country=us&max=10&apikey=f67c5f9510bb0fe57ce4f438a799ea5c");

    var response = await http.get(url);
    var jsonData = jsonDecode(response.body);

    if (jsonData["articles"] != null) {
      jsonData["articles"].forEach((element) {
        if (element['image'] != null &&
            element['description'] != null &&
            element['publishedAt'] != null &&
            element['content'] != null) {
          NewsModel newsModel = NewsModel(
            title: element['title'],
            urlToImage: element['image'],
            description: element['description'],
            author: element['source']['name'],
            publishedAt: element['publishedAt'],
            content: element['content'],
          );
          dataStore.add(newsModel);
        }
      });
    }
  }
}

// import 'dart:convert';

// import 'package:http/http.dart' as http;

// import '../model/news_model.dart';

// class NewsApi {
//   List<NewsModel> dataStore = [];
//   Future<void> getNews() async {
//     Uri url = Uri.parse(
//         "https://gnews.io/api/v4/search?q=example&lang=en&country=us&max=10&apikey=f67c5f9510bb0fe57ce4f438a799ea5c");

//     // "https://newsapi.org/v2/top-headlines?country=us&apiKey=4b9c9663f1d54250808b781c6671d71b");
//     var response = await http.get(url);
//     var jsonData = jsonDecode(response.body);
//     if (jsonData["status"] == 'ok') {
//       jsonData["articles"].forEach((element) {
//         if (element['urlToImage'] != null &&
//             element['description'] != null &&
//             element['author'] != null &&
//             element['publishedAt'] != null &&
//             element['content'] != null) {
//           NewsModel newsModel = NewsModel(
//             title: element['title'],
//             urlToImage: element['urlToImage'],
//             description: element['description'],
//             author: element['author'],
//             publishedAt: element['publishedAt'],
//             content: element['content'],
//           );
//           dataStore.add(newsModel);
//         }
//       });
//     }
//   }
// }

// class CategoryNews {
//   List<NewsModel> dataStore = [];
//   Future<void> getNews(String category) async {
//     Uri url = Uri.parse(
//         "https://gnews.io/api/v4/search?q=example&lang=en&country=us&max=10category=$category&apikey=f67c5f9510bb0fe57ce4f438a799ea5c");

//     //  "https://newsapi.org/v2/top-headlines?country=us&category=$category&apiKey=4b9c9663f1d54250808b781c6671d71b");
//     var response = await http.get(url);
//     var jsonData = jsonDecode(response.body);

//     if (jsonData["status"] == 'ok') {
//       jsonData["articles"].forEach((element) {
//         if (element['urlToImage'] != null &&
//             element['description'] != null &&
//             element['author'] != null &&
//             element['publishedAt'] != null &&
//             element['content'] != null) {
//           NewsModel newsModel = NewsModel(
//             title: element['title'],
//             urlToImage: element['urlToImage'],
//             description: element['description'],
//             author: element['author'],
//             publishedAt: element['publishedAt'],
//             content: element['content'],
//           );
//           dataStore.add(newsModel);
//         }
//       });
//     }
//   }
// }
