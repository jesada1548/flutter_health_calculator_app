import 'package:flutter/material.dart';

class AboutUi extends StatefulWidget {
  const AboutUi({super.key});

  @override
  State<AboutUi> createState() => _AboutUiState();
}

class _AboutUiState extends State<AboutUi> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Center(
            child: Column(
          children: [
            SizedBox(height: 150),
            Text(
              "Body Health Calculator",
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 40),
            Image.asset(
              'assets/images/logo.png',
              width: 150,
              height: 150,
              fit: BoxFit.cover,
            ),
            SizedBox(height: 20),
            Text(
              "คำนวณหาค่าดัชนีมวณกาย (BMI)",
            ),
            SizedBox(height: 20),
            Text(
              "คำนวณหาค่าแคลอรี่ที่ร่างกายต้องการในแต่ละวัน (BMR)",
            ),
          ],
        )),
      ),
    );
  }
}
