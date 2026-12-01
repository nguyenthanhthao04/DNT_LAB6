import 'package:flutter/material.dart';

import 'question.dart';

void main() {
  runApp(const Quizzler());
}

/// Danh sách câu hỏi đúng/sai.
const List<Question> questionBank = [
  Question('Trái Đất quay quanh Mặt Trời.', true),
  Question('Nước sôi ở 50°C ở điều kiện bình thường.', false),
  Question('Việt Nam có 63 tỉnh thành trước năm 2025.', true),
  Question('Cá voi là loài cá.', false),
  Question('Flutter do Google phát triển.', true),
  Question('Dart là ngôn ngữ lập trình của Microsoft.', false),
  Question('Một năm nhuận có 366 ngày.', true),
  Question('Mặt Trăng tự phát ra ánh sáng.', false),
];

class Quizzler extends StatelessWidget {
  const Quizzler({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Quizzler',
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.blueGrey.shade900,
        body: const SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: QuizPage(),
          ),
        ),
      ),
    );
  }
}

/// QuizPage là StatefulWidget: câu hỏi hiện tại và điểm số thay đổi
/// sau mỗi lần trả lời.
class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  /// Danh sách biểu tượng kết quả (✔ hoặc ✘) theo thứ tự trả lời.
  List<Icon> scoreKeeper = [];

  /// Vị trí câu hỏi hiện tại trong questionBank.
  int questionNumber = 0;

  /// So sánh câu trả lời của người dùng với đáp án đúng,
  /// cập nhật scoreKeeper rồi chuyển sang câu tiếp theo.
  void checkAnswer(bool userPickedAnswer) {
    final correctAnswer = questionBank[questionNumber].questionAnswer;

    setState(() {
      if (userPickedAnswer == correctAnswer) {
        scoreKeeper.add(const Icon(Icons.check, color: Colors.green));
      } else {
        scoreKeeper.add(const Icon(Icons.close, color: Colors.red));
      }

      if (questionNumber < questionBank.length - 1) {
        questionNumber++;
      } else {
        // Đã trả lời hết: quay lại câu đầu tiên và xoá điểm số cũ.
        questionNumber = 0;
        scoreKeeper = [];
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Câu hỏi hiển thị ở phần trên màn hình với font lớn.
        Expanded(
          flex: 5,
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Số thứ tự câu hỏi
                Text(
                  'Câu ${questionNumber + 1}/${questionBank.length}',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.amber.shade300,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.5,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  questionBank[questionNumber].questionText,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 25, color: Colors.white),
                ),
              ],
            ),
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(15),
            child: TextButton(
              style: TextButton.styleFrom(
                backgroundColor: Colors.green.shade600,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              onPressed: () => checkAnswer(true),
              child: const Text('Đúng', style: TextStyle(fontSize: 20)),
            ),
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(15),
            child: TextButton(
              style: TextButton.styleFrom(
                backgroundColor: Colors.red.shade400,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              onPressed: () => checkAnswer(false),
              child: const Text('Sai', style: TextStyle(fontSize: 20)),
            ),
          ),
        ),
        // Biểu tượng kết quả theo thứ tự trả lời.
        SizedBox(height: 30, child: Row(children: scoreKeeper)),
      ],
    );
  }
}
