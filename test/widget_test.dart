import 'package:flutter_test/flutter_test.dart';
import 'package:exam_schedule/main.dart';

void main() {
  testWidgets('Exam schedule displays correctly', (tester) async {
    await tester.pumpWidget(const ExamScheduleApp());

    expect(find.text('Вкупно испити: 10'), findsOneWidget);
    expect(find.text('Бази на податоци'), findsOneWidget);
  });
}