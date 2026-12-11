import 'package:bmi_calculator/Widget/BottomButton.dart';
import 'package:bmi_calculator/Widget/app_bar_widget.dart';
import 'package:bmi_calculator/Widget/card.dart';
import 'package:bmi_calculator/Widget/counter.dart';
import 'package:bmi_calculator/screen/ResultPage.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget implements PreferredSizeWidget {
  HomePage({super.key});
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final IconData maleIcon1 = Icons.male;

  final IconData femaleIcon1 = Icons.female;

  final String text1 = 'Male';

  final String text2 = 'Female';

  final Color color1 = Color(0xff333244);
  bool ismall = true;
  double height = 150;
  int weight = 0;
  int age = 0;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        bottomNavigationBar: InkWell(
          onTap: () {
            double meters = height / 100;
            double bmi = weight / (meters * meters);
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => ResultPage(
                bmi: bmi,
              )),
            );
          },

          child: BottomButton(text: 'Calculate'),
        ),
        backgroundColor: Color(0xFF24263B),
        appBar: appbar_widget(),

        body: Padding(
          padding: const EdgeInsets.only(top: 20),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  card(
                    maleIcon: maleIcon1,
                    text1: text1,
                    color: color1,
                    isSelected: ismall,
                    onTap: () {
                      setState(() {
                        ismall = true;
                      });
                    },
                  ),
                  card(
                    maleIcon: femaleIcon1,
                    text1: text2,
                    color: color1,
                    isSelected: !ismall,
                    onTap: () {
                      setState(() {
                        ismall = false;
                      });
                    },
                  ),
                ],
              ),
              SizedBox(height: 20),

              Container(
                height: 180,
                width: 330,
                decoration: BoxDecoration(
                  color: color1,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Height',
                      style: TextStyle(
                        color: Color(0xFF8B8C9E),
                        fontSize: 20,
                        fontWeight: FontWeight(300),
                      ),
                    ),
                    SizedBox(height: 4),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          '${height.round()}',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'cm',
                          style: TextStyle(
                            color: Color(0xFF8B8C9E),
                            fontSize: 20,
                            fontWeight: FontWeight(300),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 10),

                    Slider(
                      value: height,
                      min: 0,
                      max: 330,
                      onChanged: (value) {
                        setState(() {
                          height = value;
                        });
                      },
                      activeColor: Color(0xFFE83D67),
                      inactiveColor: Color(0xFF8B8C9E),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Counter(
                    color1: color1,

                    text: 'Weight',
                    weight: weight,

                    onAdd: () {
                      setState(() {
                        weight++;
                      });
                    },
                    onRemove: () {
                      if (weight > 0) {
                        setState(() {
                          weight--;
                        });
                      }
                    },
                  ),
                  Counter(
                    color1: color1,
                    weight: age,
                    text: 'Age',

                    onAdd: () {
                      setState(() {
                        age++;
                      });
                    },
                    onRemove: () {
                      if (age > 0) {
                        setState(() {
                          age--;
                        });
                      }
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
