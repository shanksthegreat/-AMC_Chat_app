import 'package:flutter/material.dart';

class InputBar extends StatefulWidget {
  final Function(String) onSendMessage;

  const InputBar({Key? key, required this.onSendMessage}) : super(key: key);

  @override
  State<InputBar> createState() => _InputBarState();
}

class _InputBarState extends State<InputBar> {
  final TextEditingController _textController = TextEditingController();

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  void _sendMessage() {
    final text = _textController.text.trim();
    if (text.isNotEmpty) {
      widget.onSendMessage(text);
      _textController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _textController,
              style: const TextStyle(
                color: Color(0xFFE9ECFF), // readable text
                fontSize: 16,
              ),
              cursorColor: const Color(0xFFB4B9FF),
              decoration: InputDecoration(
                hintText: '🪐 Ask Nebula anything...',
                hintStyle: const TextStyle(
                  color: Color(0xFF9AA0FF),
                ),
                filled: true,
                fillColor: const Color(0xFF1B1F3B), // dark input bg
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 14,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
              ),
              onSubmitted: (_) => _sendMessage(),
            ),
          ),
          const SizedBox(width: 10),
          FloatingActionButton(
            onPressed: _sendMessage,
            mini: true,
            elevation: 0,
            backgroundColor: const Color(0xFF6A5CFF), // nebula purple
            child: const Icon(
              Icons.rocket_launch,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
