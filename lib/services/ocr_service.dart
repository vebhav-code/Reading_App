import 'dart:io';

import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';

class OcrService {
  late final TextRecognizer _recognizer;

  OcrService({required bool isHindi}) {
    _recognizer = TextRecognizer(
      script: isHindi
          ? TextRecognitionScript.devanagiri
          : TextRecognitionScript.latin,
    );
  }

  Future<String> extractText(String imagePath) async {
    final inputImage = InputImage.fromFile(File(imagePath));

    final RecognizedText recognizedText =
        await _recognizer.processImage(inputImage);

    return recognizedText.text;
  }

  Future<void> dispose() async {
    await _recognizer.close();
  }
}