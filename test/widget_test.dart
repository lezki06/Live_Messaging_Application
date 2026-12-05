import 'package:flutter_test/flutter_test.dart';
import 'package:realtime_chat_app/main.dart';

void main() {
  testWidgets('Comment List renders input and Send button', (WidgetTester tester) async {
    await tester.pumpWidget(const CommentApp());

    expect(find.text('Comment List'), findsOneWidget);
    expect(find.text('Send'), findsOneWidget);
  });
}
