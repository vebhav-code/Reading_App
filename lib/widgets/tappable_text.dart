import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class TappableText extends StatefulWidget {
  final String text;
  final Function(String word) onWordTap;

  const TappableText({super.key, required this.text, required this.onWordTap});

  @override
  State<TappableText> createState() => _TappableTextState();
}

class _TappableTextState extends State<TappableText> {
  String? _activeWord;

  @override
  Widget build(BuildContext context) {
    final words = widget.text
        .split(RegExp(r'(\s+)'))
        .where((w) => w.trim().isNotEmpty)
        .toList();

    final colors = [
      AppColors.primary,
      AppColors.secondary,
      AppColors.accent,
      AppColors.purple,
    ];

    return Wrap(
      spacing: 10,
      runSpacing: 12,
      children: List.generate(words.length, (i) {
        final word = words[i];
        final clean = word.replaceAll(RegExp(r'[^\w\u0900-\u097F]'), '');
        final color = colors[i % colors.length];
        final isActive = _activeWord == word;

        return GestureDetector(
          onTap: () {
            setState(() => _activeWord = word);
            widget.onWordTap(clean);
            Future.delayed(const Duration(milliseconds: 500), () {
              if (mounted) setState(() => _activeWord = null);
            });
          },
          child: AnimatedScale(
            scale: isActive ? 1.15 : 1.0,
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeOutBack,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: isActive ? color : Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: color, width: 2.5),
                boxShadow: isActive
                    ? [BoxShadow(color: color.withOpacity(0.5), blurRadius: 10)]
                    : [],
              ),
              child: Text(
                word,
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: isActive ? Colors.white : AppColors.textDark,
                ),
              ),
            ),
          ),
        );
      }),
    );
  }
}