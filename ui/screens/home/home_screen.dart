import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';
import '../../../data/repositories/songs/song_repository_mock.dart';
import '../../../data/repositories/user_history/user_history_repository_mock.dart';
import '../../states/player_state.dart';
import 'home_content.dart';
import 'home_view_model.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => HomeViewModel(
        songRepository: SongRepositoryMock(),
        userHistoryRepository: UserHistoryRepositoryMock(),
        playerState: context.read<PlayerState>(), 
      )..init(),
      child: const HomeContent(),
    );
  }
}
