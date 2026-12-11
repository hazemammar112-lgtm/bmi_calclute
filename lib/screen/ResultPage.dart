import 'package:bmi_calculator/Widget/BottomButton.dart';
import 'package:bmi_calculator/Widget/app_bar_widget.dart';
import 'package:flutter/material.dart';

class ResultPage extends StatelessWidget {
  const ResultPage({super.key, required this.bmi});

  final double bmi;

  @override
  Widget build(BuildContext context) {
    String status;
    String message;
    Color statusColor;

    if (bmi < 18.5) {
      status = 'Underweight';
      message = 'You are under the normal body weight.';
      statusColor = Colors.orange;
    } else if (bmi < 25) {
      status = 'Normal';
      message = 'You have a normal body weight.\nGood job!';
      statusColor =  Color(0xFF21BF73);
    } else if (bmi < 30) {
      status = 'Overweight';
      message = 'You are above the normal body weight.';
      statusColor = Colors.orange;
    } else {
      status = 'Obese';
      message = 'Your weight is much higher than normal.';
      statusColor = Colors.red;
    }

    return Scaffold(
      bottomNavigationBar: InkWell(
        onTap: () => Navigator.pop(context),
        child: BottomButton(text: 'Re-Calculate'),
      ),
      backgroundColor: const Color(0xFF24263B),
      appBar: appbar_widget(),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            const SizedBox(height: 20),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Your Result',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 40,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: Container(
                width: 330,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: const Color(0xff333244),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    const SizedBox(height: 50),
                    Text(
                      status,
                      style: TextStyle(
                        color: statusColor,
                        fontSize: 30,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 7),
                    Text(
                      bmi.toStringAsFixed(1),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 70,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 26),
                    Text(
                      message,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Color(0xFF8B8C9E),
                        fontSize: 20,
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}