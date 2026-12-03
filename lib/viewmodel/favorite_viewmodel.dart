import 'dart:convert';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../model/game.dart';

class FavoriteViewModel {
  static const String _key = 'saved_favorite_games';
  static final FlutterLocalNotificationsPlugin _notif =
  FlutterLocalNotificationsPlugin();

  static Future<void> initNotification() async {
    const androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
    const settings = InitializationSettings(android: androidInit);
    await _notif.initialize(settings);
  }

  static Future<void> showNotification(String title, String body) async {
    const androidDetails = AndroidNotificationDetails(
      'game_fav_channel',
      'Notifikasi Game',
      channelDescription: 'Notifikasi aktivitas game favorit',
      importance: Importance.high,
      priority: Priority.high,
    );
    await _notif.show(
      DateTime.now().millisecond,
      title,
      body,
      const NotificationDetails(android: androidDetails),
    );
  }

  static Future<List<Game>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(_key) ?? [];
    return raw.map((e) => Game.fromJson(json.decode(e))).toList();
  }

  static Future<bool> toggleFavorite(Game game) async {
    final prefs = await SharedPreferences.getInstance();
    final list = await getFavorites();
    final isExist = list.any((item) => item.id == game.id);

    if (isExist) {
      list.removeWhere((item) => item.id == game.id);
    } else {
      list.add(game);
      await showNotification(
        'Game Favorit Ditambahkan',
        '${game.title} berhasil disimpan ke daftar favorit.',
      );
    }

    final encoded = list.map((e) => json.encode(e.toJson())).toList();
    await prefs.setStringList(_key, encoded);
    return !isExist;
  }

  static Future<bool> isFavorite(int id) async {
    final list = await getFavorites();
    return list.any((item) => item.id == id);
  }
}