import 'package:flutter/material.dart';
import '../model/game.dart';
import '../viewmodel/favorite_viewmodel.dart';
import 'detail.dart';

class FavoriteView extends StatefulWidget {
  const FavoriteView({super.key});

  @override
  State<FavoriteView> createState() => _FavoriteViewState();
}

class _FavoriteViewState extends State<FavoriteView> {
  List<Game> _favorites = [];

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final data = await FavoriteViewModel.getFavorites();
    setState(() => _favorites = data);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Game Favorit')),
      body: _favorites.isEmpty
          ? const Center(child: Text('Belum ada game favorit'))
          : ListView.builder(
        itemCount: _favorites.length,
        itemBuilder: (context, index) {
          final game = _favorites[index];
          return ListTile(
            leading: Image.network(game.thumbnail, width: 70, fit: BoxFit.cover),
            title: Text(game.title),
            subtitle: Text(game.genre),
            trailing: IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: () async {
                await FavoriteViewModel.toggleFavorite(game);
                _loadData();
              },
            ),
            onTap: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => Detail(gameTerpilih: game.id)),
              );
              _loadData();
            },
          );
        },
      ),
    );
  }
}