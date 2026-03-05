import 'package:flutter/widgets.dart';
import '../../../../data/repositories/songs/song_repository.dart';
import '../../../states/player_state.dart';
import '../../../../model/songs/song.dart';

class LibraryViewModel extends ChangeNotifier{
  final SongRepository songRepository;
  final PlayerState playerState;

  late List<Song> _songs = [];

  LibraryViewModel({required this.songRepository, required this.playerState});

  List<Song> get songs => _songs;

  Future<void> init() async {
    _songs = songRepository.fetchSongs();

    playerState.addListener(() {
      notifyListeners();
    });

    notifyListeners();
  }

  void play(Song song) {
    playerState.start(song);
  }

  void stop() {
    playerState.stop();
  }

  bool isPlaying(Song song) {
    return playerState.currentSong?.id == song.id;
  }
}
