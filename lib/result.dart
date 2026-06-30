import 'package:flutter/material.dart';

class Result extends StatelessWidget {
  int totalQ;
  int correct;
  double percentage;
  Result(this.totalQ, this.correct, this.percentage);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: AlertDialog(
          title: Text(
            "RESULT",
            style: TextStyle(
              color: Colors.white,
              fontSize: 32,
              fontWeight: FontWeight.bold,
            ),
          ),
          content: Column(
            children: [
              Text(""),
              Text(""),
              Text("")
            ],
          ),
        ),
      ),
    );
  }
}
