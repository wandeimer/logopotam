import 'package:get_it/get_it.dart';
import 'package:pipes/domain/audio_service.dart';

final getIt = GetIt.instance;

Future<void> setupDI() async {
  final audioService = AudioService();

  getIt.registerSingleton<AudioService>(audioService);

  await audioService.init();

  const audioFiles = [
    'background.mp3',
    'press.mp3',
    'victory.mp3',
  ];

  await Future.wait(
    audioFiles.map(audioService.preloadSfx),
  );
}
