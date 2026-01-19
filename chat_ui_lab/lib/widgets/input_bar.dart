import 'package:flutter/material.dart';

// Change InputBar to be a StatefulWidget
class InputBar extends StatefulWidget {
  final Function(String) onSendMessage;
  const InputBar({super.key, required this.onSendMessage});

  // This is the correct way to create a State for a StatefulWidget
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

  // Moved the _sendMessage function inside the State class
  void _sendMessage() {
    final text = _textController.text.trim();
    if (text.isNotEmpty) {
      // Access the onSendMessage callback via the 'widget' property
      widget.onSendMessage(text);
      _textController.clear();
    }
  }

  // The build method belongs inside the State class
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0), // Use const for better performance
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _textController,
              decoration: InputDecoration(
                hintText: 'Type your message...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              ),
              onSubmitted: (value) => _sendMessage(),
            ),
          ),
          const SizedBox(width: 8),
          FloatingActionButton(
            onPressed: _sendMessage,
            mini: true,
            backgroundColor: Colors.blue,
            child: const Icon(Icons.send, color: Colors.white), // Added icon color for visibility
          ),
        ],
      ),
    );
  }
}
