import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../theme/app_theme.dart';
import 'reader_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isHindi = false;

  Future<void> _pickImage(ImageSource source) async {
    final picked = await ImagePicker().pickImage(source: source, imageQuality: 90);
    if (picked == null) return;
    if (!mounted) return;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ReaderScreen(imagePath: picked.path, isHindi: isHindi),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text("📖", style: TextStyle(fontSize: 90)),
              const SizedBox(height: 8),
              const Text(
                "Word Buddy",
                style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.w900,
                  color: AppColors.primary,
                ),
              ),
              const Text(
                "Let's read together! 🌟",
                style: TextStyle(fontSize: 18, color: AppColors.textDark),
              ),
              const SizedBox(height: 40),

              // Language picker as big colorful toggle cards
              Row(
                children: [
                  Expanded(
                    child: _LangCard(
                      emoji: "🇬🇧",
                      label: "English",
                      selected: !isHindi,
                      color: AppColors.secondary,
                      onTap: () => setState(() => isHindi = false),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _LangCard(
                      emoji: "🇮🇳",
                      label: "हिन्दी",
                      selected: isHindi,
                      color: AppColors.purple,
                      onTap: () => setState(() => isHindi = true),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 48),

              _BigButton(
                emoji: "📸",
                label: "Take a Photo",
                color: AppColors.primary,
                onTap: () => _pickImage(ImageSource.camera),
              ),
              const SizedBox(height: 16),
              _BigButton(
                emoji: "🖼️",
                label: "Choose a Picture",
                color: AppColors.accent,
                textColor: AppColors.textDark,
                onTap: () => _pickImage(ImageSource.gallery),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LangCard extends StatelessWidget {
  final String emoji, label;
  final bool selected;
  final Color color;
  final VoidCallback onTap;
  const _LangCard({required this.emoji, required this.label, required this.selected, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 20),
        decoration: BoxDecoration(
          color: selected ? color : Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: color, width: 3),
          boxShadow: selected
              ? [BoxShadow(color: color.withOpacity(0.4), blurRadius: 12, offset: const Offset(0, 4))]
              : [],
        ),
        child: Column(
          children: [
            Text(emoji, style: const TextStyle(fontSize: 32)),
            const SizedBox(height: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: selected ? Colors.white : AppColors.textDark,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BigButton extends StatelessWidget {
  final String emoji, label;
  final Color color;
  final Color textColor;
  final VoidCallback onTap;
  const _BigButton({required this.emoji, required this.label, required this.color, this.textColor = Colors.white, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 22),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(28),
          boxShadow: [BoxShadow(color: color.withOpacity(0.5), blurRadius: 10, offset: const Offset(0, 5))],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(emoji, style: const TextStyle(fontSize: 28)),
            const SizedBox(width: 10),
            Text(label, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: textColor)),
          ],
        ),
      ),
    );
  }
}