/// Widget Smart Quick Reply untuk aplikasi Flowa chat
import 'package:flutter/material.dart';

class SmartQuickReplyBar extends StatelessWidget {
  final String lastMessage;
  final ValueChanged<String> onReplySelected;

  const SmartQuickReplyBar({
    Key? key,
    required this.lastMessage,
    required this.onReplySelected,
  }) : super(key: key);

  List<String> _getSuggestions(String message) {
    final lower = message.toLowerCase();
    if (lower.contains('makan') || lower.contains('lapar')) {
      return ['Sudah dong! 😋', 'Belum nih, kamu?', 'Lagi sibuk masak'];
    } else if (lower.contains('halo') || lower.contains('hai') || lower.contains('pagi')) {
      return ['Halo juga! 👋', 'Hai! Ada yang bisa dibantu?', 'Halo, apa kabar?'];
    } else if (lower.contains('dimana') || lower.contains('lokasi') || lower.contains('posisi')) {
      return ['Lagi di jalan 🚗', 'Di rumah aja nih', 'Segera sampai!'];
    } else if (lower.contains('terima kasih') || lower.contains('makasih')) {
      return ['Sama-sama! 😊', 'Dengan senang hati', 'Mantap! 👍'];
    }
    // Default general suggestions
    return ['Baik, mengerti 👍', 'Siap!', 'Ntar ya kabari lagi'];
  }

  @override
  Widget build(BuildContext context) {
    final suggestions = _getSuggestions(lastMessage);
    if (suggestions.isEmpty) return const SizedBox.shrink();

    return Container(
      height: 48,
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: suggestions.length,
        separatorBuilder: (context, index) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final reply = suggestions[index];
          return ActionChip(
            label: Text(reply, style: const TextStyle(fontSize: 13)),
            backgroundColor: Theme.of(context).primaryColor.withOpacity(0.1),
            labelStyle: TextStyle(color: Theme.of(context).primaryColor),
            onPressed: () => onReplySelected(reply),
          );
        },
      ),
    );
  }
}
