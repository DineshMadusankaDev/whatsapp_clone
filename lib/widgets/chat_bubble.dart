import 'package:flutter/material.dart';
import 'widgets/chat_bubble.dart'; // import your widget

class ChatScreen extends StatelessWidget {
  final List<Map<String, dynamic>> messages = [
    {'text': 'Hey there!', 'isMe': true},
    {'text': 'Hi! How are you?', 'isMe': false},
    {'text': 'I’m good, thanks!', 'isMe': true},
    {'text': 'Nice to hear!', 'isMe': false},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Chat'), backgroundColor: Colors.green),
      body: ListView.builder(
        padding: EdgeInsets.symmetric(vertical: 8),
        itemCount: messages.length,
        itemBuilder: (context, index) {
          final msg = messages[index];
          return ChatBubble(message: msg['text'], isMe: msg['isMe']);
        },
      ),
    );
  }
}
