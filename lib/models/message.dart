import 'package:cloud_firestore/cloud_firestore.dart';

class Message {
  final String id;
  final String text;
  final String sender;
  final DateTime createdAt;

  const Message({
    required this.id,
    required this.text,
    required this.sender,
    required this.createdAt,
  });

  factory Message.fromFirestore(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data() ?? {};
    final timestamp = data['createdAt'] as Timestamp?;
    return Message(
      id: doc.id,
      text: (data['text'] as String?) ?? '',
      sender: (data['sender'] as String?) ?? 'Anonymous',
      createdAt: timestamp?.toDate() ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'text': text,
      'sender': sender,
      'createdAt': FieldValue.serverTimestamp(),
    };
  }
}
