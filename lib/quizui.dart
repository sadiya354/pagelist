import 'package:flutter/material.dart';
import 'package:pagelist/q.dart';
import 'package:pagelist/result.dart';

class Quizui extends StatefulWidget {
  const Quizui({super.key});

  @override
  State<Quizui> createState() => _QuizuiState();
}

class _QuizuiState extends State<Quizui> {
  late PageController pc;
  late List<String?> useranswer;
  @override
  void initState() {
    super.initState();
    pc = PageController();
    useranswer = List.filled(question.length, null);
  }

  Color getoptioncolor(String options, int index) {
    if (useranswer[index] != null) {
      if (question[index]["correct"] == options) {
        return Colors.green;
      } else if (useranswer[index] == options) {
        return Colors.red;
      } else {
        return Colors.transparent;
      }
    }
    return Colors.transparent;
  }

  void showResult() {
    int totalQ = question.length;
    int correct = 0;
    for (int i = 0; i < totalQ; i++) {
      if (useranswer[i] == question[i]["correct"]) {
        correct++;
      }
    }
    double percentage = (correct / totalQ) * 100;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => Result(totalQ, correct, percentage),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Expanded(
        child: PageView.builder(
          controller: pc,
          itemCount: question.length,
          itemBuilder: (context, index) {
            return Center(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      question[index]["Q"],
                      style: TextStyle(
                        color: Color.fromARGB(255, 255, 255, 255),
                        fontWeight: .bold,
                        fontSize: 30,
                        fontStyle: .italic,
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                  Column(
                    children: List.generate(question[index]["options"].length, (
                      oindex,
                    ) {
                      return Padding(
                        padding: const EdgeInsets.all(5.0),
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              useranswer[index] =
                                  question[index]["options"][oindex];
                            });
                          },
                          child: Container(
                            width: double.infinity,
                            height: 50,
                            decoration: BoxDecoration(
                              color: getoptioncolor(
                                question[index]["options"][oindex],
                                index,
                              ),
                              borderRadius: BorderRadius.circular(30),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text(
                                question[index]["options"][oindex],
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    }),
                  ),
                  MaterialButton(
                    onPressed: () {
                      if (index < question.length - 1) {
                        pc.nextPage(
                          duration: Duration(seconds: 1),
                          curve: Curves.ease,
                        );
                      } else {
                        showResult();
                      }
                    },
                    textColor: Colors.amber,
                    color: Colors.black,
                    height: 65,
                    minWidth: 200,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      index < question.length - 1 ? "Next" : "Submitt",
                      style: TextStyle(fontSize: 18),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
