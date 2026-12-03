import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/game.dart';
import '../model/detailgame.dart';

class FetchGame {
  static const String _baseUrl = 'https://www.freetogame.com/api';

  Future<List<Game>> fetchGames({String? platform, String? category}) async {
    final queryParams = <String, String>{};
    if (platform != null && platform != 'all') {
      queryParams['platform'] = platform;
    }
    if (category != null && category != 'all') {
      queryParams['category'] = category;
    }

    final uri = Uri.parse('$_baseUrl/games').replace(queryParameters: queryParams);
    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      return data.map((json) => Game.fromJson(json)).toList();
    } else {
      throw Exception('Gagal memuat data game');
    }
  }

  Future<DetailGame> fetchDetailGame(int id) async {
    final response = await http.get(Uri.parse('$_baseUrl/game?id=$id'));
    if (response.statusCode == 200) {
      return DetailGame.fromJson(json.decode(response.body));
    } else {
      throw Exception('Gagal memuat detail game');
    }
  }
}


Future<List<Game>> fetchGames() async {
  return FetchGame().fetchGames();
}

Future<DetailGame> fetchDataFromAPI(int idGame) async {
  return FetchGame().fetchDetailGame(idGame);
}