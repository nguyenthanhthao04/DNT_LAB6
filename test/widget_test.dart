import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:quizzler/main.dart';

Future<void> answer(WidgetTester tester, bool value) async {
  await tester.tap(find.text(value ? 'Đúng' : 'Sai'));
  await tester.pump();
}

void main() {
  testWidgets('Hiển thị câu hỏi đầu tiên, hai nút và chưa có điểm',
      (tester) async {
    await tester.pumpWidget(const Quizzler());

    expect(find.text(questionBank[0].questionText), findsOneWidget);
    expect(find.text('Đúng'), findsOneWidget);
    expect(find.text('Sai'), findsOneWidget);
    expect(find.byIcon(Icons.check), findsNothing);
    expect(find.byIcon(Icons.close), findsNothing);
  });

  testWidgets('Trả lời đúng hiện ✔, trả lời sai hiện ✘, rồi sang câu tiếp',
      (tester) async {
    await tester.pumpWidget(const Quizzler());

    await answer(tester, questionBank[0].questionAnswer);
    expect(find.byIcon(Icons.check), findsOneWidget);
    expect(find.text(questionBank[1].questionText), findsOneWidget);

    await answer(tester, !questionBank[1].questionAnswer);
    expect(find.byIcon(Icons.close), findsOneWidget);
    expect(find.text(questionBank[2].questionText), findsOneWidget);
  });

  testWidgets('Trả lời hết thì quay lại câu đầu và xoá điểm số',
      (tester) async {
    await tester.pumpWidget(const Quizzler());

    for (var i = 0; i < questionBank.length - 1; i++) {
      await answer(tester, questionBank[i].questionAnswer);
    }
    expect(find.byIcon(Icons.check), findsNWidgets(questionBank.length - 1));
    expect(find.text(questionBank.last.questionText), findsOneWidget);

    await answer(tester, questionBank.last.questionAnswer);
    expect(find.text(questionBank[0].questionText), findsOneWidget);
    expect(find.byIcon(Icons.check), findsNothing);
    expect(find.byIcon(Icons.close), findsNothing);
  });
}
