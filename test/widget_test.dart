import 'package:flutter_test/flutter_test.dart';
import 'package:realtime_chat_app/models/message.dart';

void main() {
  test('Message model stores text, sender, and timestamp', () {
    final now = DateTime(2026, 12, 5, 15, 0);
    final message = Message(
      id: '1',
      text: 'Hello!',
      sender: 'User 1',
      createdAt: now,
    );

    expect(message.id, '1');
    expect(message.text, 'Hello!');
    expect(message.sender, 'User 1');
    expect(message.createdAt, now);

    final firestoreMap = message.toFirestore();
    expect(firestoreMap['text'], 'Hello!');
    expect(firestoreMap['sender'], 'User 1');
    expect(firestoreMap.containsKey('createdAt'), isTrue);
  });
}
