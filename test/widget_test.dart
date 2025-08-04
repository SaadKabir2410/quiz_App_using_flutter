import 'package:flutter_test/flutter_test.dart';
import 'package:quizify/main.dart'; // Use correct lowercase import

void main() {
  testWidgets('App launches without crashing', (WidgetTester tester) async {
    // Build QuizifyApp and trigger a frame
    await tester.pumpWidget(const QuizifyApp());

    // Check if Login screen appears
    expect(find.text('Quizify Login'), findsOneWidget);
  });
}
