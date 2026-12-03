import 'package:flutter/material.dart';
import '../model/game.dart';
import '../viewmodel/fetchgame.dart';
import '../viewmodel/favorite_viewmodel.dart';
import 'detail.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  late Future<List<Game>> _futureGames;
  Set<int> _favoriteIds = {};

  @override
  void initState() {
    super.initState();
    _futureGames = FetchGame().fetchGames();
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    final favs = await FavoriteViewModel.getFavorites();
    if (!mounted) return;
    setState(() {
      _favoriteIds = favs.map((g) => g.id).toSet();
    });
  }

  Future<void> _onToggleFavorite(Game game) async {
    final isSaved = await FavoriteViewModel.toggleFavorite(game);
    await _loadFavorites();
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          isSaved
              ? '${game.title} disimpan ke Game Favorit'
              : '${game.title} dihapus dari Game Favorit',
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Saran Game Gratis'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: FutureBuilder<List<Game>>(
        future: _futureGames,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(
              child: ElevatedButton(
                onPressed: () {
                  setState(() {
                    _futureGames = FetchGame().fetchGames();
                  });
                },
                child: const Text('Muat Ulang'),
              ),
            );
          }

          final games = snapshot.data ?? [];

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: games.length,
            itemBuilder: (context, index) {
              final game = games[index];
              final isFav = _favoriteIds.contains(game.id);

              return Card(
                margin: const EdgeInsets.only(bottom: 10),
                child: ListTile(
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(
                      game.thumbnail,
                      width: 80,
                      height: 55,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) =>
                      const Icon(Icons.videogame_asset, size: 40),
                    ),
                  ),
                  title: Text(
                    game.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text('${game.genre} • ${game.platform}'),
                  trailing: IconButton(
                    icon: Icon(
                      isFav ? Icons.favorite : Icons.favorite_border,
                      color: isFav ? Colors.red : Colors.grey,
                    ),
                    onPressed: () => _onToggleFavorite(game),
                  ),
                  onTap: () async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => Detail(gameTerpilih: game.id),
                      ),
                    );
                    _loadFavorites();
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}