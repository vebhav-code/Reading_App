import 'package:flutter_tts/flutter_tts.dart';

class TtsService {
  final FlutterTts _tts = FlutterTts();

  Future<void> init({required bool isHindi}) async {
    await _tts.setLanguage(isHindi ? "hi-IN" : "en-US");
    await _tts.setSpeechRate(0.45); // slower = clearer for learners
    await _tts.setVolume(1.0);
  }

  Future<void> speak(String word) async {
    await _tts.stop();
    await _tts.speak(word);
  }
}