import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';

class AudioService {
  final AudioPlayer _musicPlayer = AudioPlayer();

  final Map<String, AudioPool> _sfxPools = {};

  final ValueNotifier<double> musicVolume = ValueNotifier(0.5);
  final ValueNotifier<double> sfxVolume = ValueNotifier(0.7);

  double _previousMusicVolume = 0.5;
  double _previousSfxVolume = 0.7;

  late final AudioContext _audioContext;

  Future<void> init() async {
    _audioContext = AudioContext(
      android: const AudioContextAndroid(
        contentType: AndroidContentType.music,
        usageType: AndroidUsageType.game,
        audioFocus: AndroidAudioFocus.none,
      ),
      iOS: AudioContextIOS(
        category: AVAudioSessionCategory.ambient,
      ),
    );

    await _musicPlayer.setAudioContext(_audioContext);
    await _musicPlayer.setReleaseMode(ReleaseMode.loop);
    await _musicPlayer.setVolume(musicVolume.value);

    musicVolume.addListener(() {
      _musicPlayer.setVolume(musicVolume.value);
    });
  }

  Future<void> playMusic(String file) async {
    await _musicPlayer.play(AssetSource('sounds/$file'));
  }

  Future<void> stopMusic() async {
    await _musicPlayer.stop();
  }

  Future<void> preloadSfx(String file, {int maxPlayers = 4}) async {
    final pool = await AudioPool.create(
      source: AssetSource('sounds/$file'),
      maxPlayers: maxPlayers,
    );

    _sfxPools[file] = pool;
  }

  Future<void> playSfx(String file) async {
    final pool = _sfxPools[file];
    if (pool == null) return;

    if (sfxVolume.value == 0) return;

    await pool.start(volume: sfxVolume.value);
  }

  void setMusicVolume(double value) {
    musicVolume.value = value;
  }

  void setSfxVolume(double value) {
    sfxVolume.value = value;
  }

  void toggleMusicMute() {
    if (musicVolume.value > 0) {
      _previousMusicVolume = musicVolume.value;
      musicVolume.value = 0;
    } else {
      musicVolume.value = _previousMusicVolume;
    }
  }

  void toggleSfxMute() {
    if (sfxVolume.value > 0) {
      _previousSfxVolume = sfxVolume.value;
      sfxVolume.value = 0;
    } else {
      sfxVolume.value = _previousSfxVolume;
    }
  }

  Future<void> dispose() async {
    await _musicPlayer.dispose();
    for (final pool in _sfxPools.values) {
      await pool.dispose();
    }
  }
}
