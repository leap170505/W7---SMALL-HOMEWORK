import 'package:flutter/widgets.dart';

import '../../../data/repositories/songs/song_repository.dart';
import '../../../data/repositories/user_history/user_history_repository.dart';
import '../../../model/songs/song.dart';
import '../../states/player_state.dart';

class HomeViewModel extends ChangeNotifier {
  final SongRepository songRepository;
  final UserHistoryRepository userHistoryRepository;
  final PlayerState playerState;

  List<Song> recentSongs = [];
  List<Song> recommendedSongs = [];

  HomeViewModel({
    required this.songRepository,
    required this.userHistoryRepository,
    required this.playerState,
  });

  Future<void> init() async {
    final allSongs = await songRepository.fetchSongs();
    final recentIds = await userHistoryRepository.fetchRecentSongIds();

    recentSongs = allSongs
        .where((song) => recentIds.contains(song.id))
        .toList();

    recommendedSongs = allSongs
        .where((song) => !recentIds.contains(song.id))
        .toList();

    playerState.addListener(() {
      notifyListeners();
    });

    notifyListeners();
  }

  bool isPlaying(Song song) {
    return playerState.currentSong?.id == song.id;
  }

  void play(Song song) {
    playerState.start(song);
  }

  void stop() {
    playerState.stop();
  }
}
