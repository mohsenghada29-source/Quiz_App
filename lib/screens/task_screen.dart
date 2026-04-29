import 'package:flutter/material.dart';
import 'package:flutter14/constants/extention.dart';
import 'package:flutter14/models/question_model.dart';
import 'package:flutter14/models/quiz_model.dart';
import 'package:flutter14/screens/category_screen.dart';
import 'package:sleek_circular_slider/sleek_circular_slider.dart';

class TaskScreen extends StatefulWidget {
  const TaskScreen({super.key});

  @override
  State<TaskScreen> createState() => _TaskScreenState();
}

class _TaskScreenState extends State<TaskScreen> {
  int index1 = 0;
  int score = 0;
  String selectedAnswer = '';
  String correctAnswer = '';

  @override
  Widget build(BuildContext context) {
    final int index =
        ModalRoute.of(context)!.settings.arguments as int;

    /// 🔥 أهم تعديل
    final currentQuestions = questions[index];

    return Scaffold(
      backgroundColor: const Color(0xffF5F6FA),
      body: SafeArea(
        child: Column(
          children: [

            /// HEADER
            Container(
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF4A00E0), Color(0xFF8E2DE2)],
                ),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: Column(
                children: [

                  ClipRRect(
                    borderRadius: BorderRadius.circular(50),
                    child: Image.asset(
                      images[index],
                      width: 70,
                      height: 70,
                    ),
                  ),

                  10.gap,

                  Text(
                    names[index],
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  8.gap,

                  Text(
                    'Question ${index1+1}/${currentQuestions.length}',
                    style: const TextStyle(color: Colors.white70),
                  ),

                  15.gap,

                  LinearProgressIndicator(
                    value: (index1+1) / questions[index].length,
                    backgroundColor: Colors.white24,
                    color: Colors.white,
                  ),
                ],
              ),
            ),

            40.gap,

            /// QUESTION CARD
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              margin: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                children: [

                  Text(
                    currentQuestions[index1].ques,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  20.gap,

                  for (int i = 0;
                      i < currentQuestions[index1].answers.length;
                      i++)
                    Padding(
                      padding:
                          const EdgeInsets.symmetric(vertical: 6),
                      child: SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            elevation: 5,
                            backgroundColor:
                                selectedAnswer == ''
                                    ? Colors.deepPurple.shade200
                                    : correctAnswer ==
                                            currentQuestions[index1]
                                                .answers[i]
                                        ? Colors.green
                                        : selectedAnswer ==
                                                currentQuestions[index1]
                                                    .answers[i]
                                            ? Colors.red
                                            : Colors
                                                .deepPurple.shade200,
                            shape: RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.circular(15),
                            ),
                          ),
                          onPressed: () {
                            setState(() {
                              correctAnswer =
                                  currentQuestions[index1]
                                      .correctAnswer;
                              selectedAnswer =
                                  currentQuestions[index1]
                                      .answers[i];
                            });

                            Future.delayed(
                                const Duration(seconds: 1), () {
                              setState(() {

                                /// 👇 نحسب الاسكور قبل ما نزود index
                                if (correctAnswer ==
                                    selectedAnswer) {
                                  score++;
                                }

                                if (index1 <
                                    currentQuestions.length - 1) {
                                  selectedAnswer = '';
                                  index1++;
                                } else {
                                  showResultDialog(
                                      currentQuestions.length);
                                }
                              });
                            });
                          },
                          child: Text(
                            currentQuestions[index1].answers[i],
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 🔥 عدلت الديالوج كمان
  void showResultDialog(int totalQuestions) {
    double percentage = (score / totalQuestions) * 100;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: const Center(
            child: Text(
              "Quiz Result",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SleekCircularSlider(
                appearance: CircularSliderAppearance(
                  size: 160,
                  customWidths:
                      CustomSliderWidths(progressBarWidth: 12),
                  infoProperties: InfoProperties(
                    modifier: (double value) {
                      return "${value.toInt()}%";
                    },
                  ),
                ),
                min: 0,
                max: 100,
                initialValue: percentage,
              ),
              const SizedBox(height: 10),
              Text(
                "$score / $totalQuestions Correct",
              ),
            ],
          ),
          actionsAlignment:
              MainAxisAlignment.spaceEvenly,
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                setState(() {
                  index1 = 0;
                  score = 0;
                  selectedAnswer = '';
                  correctAnswer = '';
                });
              },
              child: const Text("Restart Quiz"),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        const CategoryScreen(),
                  ),
                );
              },
              child: const Text("Back To Home"),
            ),
          ],
        );
      },
    );
  }
}
