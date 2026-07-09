import 'package:flutter/material.dart';
import '../services/ocr_service.dart';
import '../services/tts_service.dart';
import '../widgets/tappable_text.dart';
import '../theme/app_theme.dart';

class ReaderScreen extends StatefulWidget {
  final String imagePath;
  final bool isHindi;
  const ReaderScreen({super.key, required this.imagePath, required this.isHindi});

  @override
  State<ReaderScreen> createState() => _ReaderScreenState();
}

class _ReaderScreenState extends State<ReaderScreen> {
  late final OcrService _ocr;
  late final TtsService _tts;
  String _text = "";
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _ocr = OcrService(isHindi: widget.isHindi);
    _tts = TtsService();
    _process();
  }

  Future<void> _process() async {
    await _tts.init(isHindi: widget.isHindi);
    final extracted = await _ocr.extractText(widget.imagePath);
    setState(() {
      _text = extracted.isEmpty ? "😕 Couldn't find words. Try a clearer photo!" : extracted;
      _loading = false;
    });
  }

  @override
  void dispose() {
    _ocr.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        elevation: 0,
        title: const Text("👉 Tap a word to hear it!",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: _loading
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(color: AppColors.primary),
                  SizedBox(height: 16),
                  Text("Reading your picture... 🔍", style: TextStyle(fontSize: 18)),
                ],
              ),
            )
          : SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: TappableText(text: _text, onWordTap: _tts.speak),
            ),
    );
  }
}