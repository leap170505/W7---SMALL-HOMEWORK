import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

import '../library/widgets/library_content.dart';
import 'home_view_model.dart';

class HomeContent extends StatelessWidget {
  const HomeContent({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeViewModel homeViewModel = context.watch<HomeViewModel>(); 

    return Column(
      children: [
        Text("Your recent songs"),
        ...homeViewModel.recentSongs.map((song) => SongTile(
          song: song,
          isPlaying: homeViewModel.isPlaying(song),
          onTap: () => homeViewModel.play(song),
        )),

        Text("You might also like"),
        ...homeViewModel.recommendedSongs.map((song) => SongTile(
          song: song,
          isPlaying: homeViewModel.isPlaying(song),
          onTap: () => homeViewModel.play(song),
        )),
      ],
    );
  }
}