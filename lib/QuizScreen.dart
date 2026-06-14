import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quizlogic/AppRoutes.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int currentQuestionIndex = 0;
  int score = 0;
  bool isAnswered = false;
  int? selectedAnswerIndex;

  final List<Map<String, dynamic>> questions = [
    {
      "question": "Flutter এ State Management কেন দরকার?",
      "options": [
        "UI design করার জন্য",
        "Data এবং UI update control করার জন্য",
        "App install করার জন্য",
        "Image load করার জন্য",
      ],
      "answer": 1,
    },
    {
      "question": "setState() কী করে?",
      "options": [
        "App বন্ধ করে",
        "UI rebuild করে",
        "Database delete করে",
        "API call করে",
      ],
      "answer": 1,
    },
    {
      "question": "StatefulWidget কখন ব্যবহার করা হয়?",
      "options": [
        "যখন UI change হয় না",
        "যখন UI dynamic/changeable হয়",
        "শুধু image দেখানোর জন্য",
        "শুধু text দেখানোর জন্য",
      ],
      "answer": 1,
    },
  ];

  void checkAnswer(int index) {
    if (isAnswered) return;

    setState(() {
      selectedAnswerIndex = index;
      isAnswered = true;

      if (index == questions[currentQuestionIndex]["answer"]) {
        score++;
      }
    });
  }

  void nextQuestion() {
    if (currentQuestionIndex < questions.length - 1) {
      setState(() {
        currentQuestionIndex++;
        isAnswered = false;
        selectedAnswerIndex = null;
      });
    } else {
      Get.toNamed(AppRoutes.RESULTSCREEN, arguments: score);
    }
  }

  void restartQuiz() {
    setState(() {
      currentQuestionIndex = 0;
      score = 0;
      isAnswered = false;
      selectedAnswerIndex = null;
    });

    Navigator.pop(context);
  }

  void showResultDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) {
        return AlertDialog(
          title: const Text("Quiz Completed"),
          content: Text("Your Score: $score / ${questions.length}"),
          actions: [
            TextButton(
              onPressed: restartQuiz,
              child: const Text("Restart"),
            ),
          ],
        );
      },
    );
  }

  Color getOptionColor(int index) {
    if (!isAnswered) return Colors.white;

    final correctAnswer = questions[currentQuestionIndex]["answer"];

    if (index == correctAnswer) {
      return Colors.green.shade300;
    } else if (index == selectedAnswerIndex) {
      return Colors.red.shade300;
    }

    return Colors.white;
  }

  @override
  Widget build(BuildContext context) {
    final question = questions[currentQuestionIndex];

    return Scaffold(
      appBar: AppBar(
        title: const Text("State Management Quiz"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            LinearProgressIndicator(
              value: (currentQuestionIndex + 1) / questions.length,
              minHeight: 8,
              borderRadius: BorderRadius.circular(20),
            ),

            const SizedBox(height: 25),

            Text(
              "Question ${currentQuestionIndex + 1}/${questions.length}",
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 12),

            Text(
              question["question"],
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 25),

            ...List.generate(question["options"].length, (index) {
              return GestureDetector(
                onTap: () => checkAnswer(index),
                child: Container(
                  width: double.infinity,
                  margin: const EdgeInsets.only(bottom: 14),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: getOptionColor(index),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: Colors.deepPurple.shade100,
                    ),
                  ),
                  child: Text(
                    question["options"][index],
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              );
            }),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: isAnswered ? nextQuestion : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                  disabledBackgroundColor: Colors.grey.shade300,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: Text(
                  currentQuestionIndex == questions.length - 1
                      ? "Finish Quiz"
                      : "Next Question",
                  style: const TextStyle(fontSize: 17),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}