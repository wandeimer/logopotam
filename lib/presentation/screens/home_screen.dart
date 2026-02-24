import 'dart:async';

import 'package:flutter/material.dart';
import 'package:pipes/domain/models/difficulty.dart';
import 'package:pipes/presentation/screens/game_screen.dart';
import 'package:pipes/presentation/widgets/home/logo.dart';
import 'package:pipes/presentation/widgets/home/start_buttons.dart';
import 'package:pipes/domain/audio_service.dart';
import 'package:pipes/domain/di/setup_di.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final audio = getIt<AudioService>();

  @override
  Widget build(final BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Spacer(flex: 1),
          ValueListenableBuilder<double>(
            valueListenable: audio.musicVolume,
            builder: (context, volume, _) {
              return Row(
                children: [
                  IconButton(
                    icon: Icon(
                      volume == 0 ? Icons.music_off : Icons.music_note,
                    ),
                    onPressed: audio.toggleMusicMute,
                  ),
                  Expanded(
                    child: Slider(
                      value: volume,
                      min: 0,
                      max: 1,
                      onChanged: audio.setMusicVolume,
                    ),
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: 20),
          ValueListenableBuilder<double>(
            valueListenable: audio.sfxVolume,
            builder: (context, volume, _) {
              return Row(
                children: [
                  IconButton(
                    icon: Icon(
                      volume == 0 ? Icons.volume_off : Icons.volume_up,
                    ),
                    onPressed: audio.toggleSfxMute,
                  ),
                  Expanded(
                    child: Slider(
                      value: volume,
                      min: 0,
                      max: 1,
                      onChanged: audio.setSfxVolume,
                    ),
                  ),
                ],
              );
            },
          ),
          const Spacer(flex: 5),
          const Logo(),
          const Spacer(flex: 5),
          StartButtons(onPressed: start),
          const Spacer(),
        ],
      ),
    );
  }

  FutureOr<void> start(final Difficulty difficulty) async {
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => GameScreen(size: difficulty.size),
      ),
    );
  }
}
