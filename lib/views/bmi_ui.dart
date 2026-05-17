// ignore_for_file: sort_child_properties_last

import 'package:flutter/material.dart';

class BMIUi extends StatefulWidget {
  const BMIUi({super.key});

  @override
  State<BMIUi> createState() => _BMIUiState();
}

class _BMIUiState extends State<BMIUi> {
  int selectIndexItem = 0;
  TextEditingController weightCtrl = TextEditingController();
  TextEditingController heightCtrl = TextEditingController();
  double bmiValue = 0;
  String bmiResult = 'การแปลผล';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsetsGeometry.symmetric(
            vertical: 40,
            horizontal: 36,
          ),
          child: Center(
              child: Column(
            children: [
              Text(
                textAlign: TextAlign.center,
                'คำนวณหาค่าดัชนีมวณกาย (BMI)',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 20),
              Image.asset('assets/images/bmi.png',
                  width: 140, height: 140, fit: BoxFit.cover),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "น้ำหนัก (kg.)",
                ),
              ),
              TextField(
                controller: weightCtrl,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  hintText: "กรุณากรอกน้ำหนัก",
                ),
              ),
              SizedBox(height: 10),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "ส่วนสูง (cm.)",
                ),
              ),
              TextField(
                controller: heightCtrl,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  hintText: "กรุณากรอกส่วนสูง",
                ),
              ),
              SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {
                  if (weightCtrl.text.isEmpty || heightCtrl.text.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text("กรุณากรอกข้อมูลให้ครบถ้วน"),
                        backgroundColor: Colors.red,
                        duration: Duration(seconds: 1),
                      ),
                    );
                    return;
                  }
                  double w = double.parse(weightCtrl.text);
                  double h = double.parse(heightCtrl.text);
                  double bmi = w / ((h / 100) * (h / 100));
                  setState(() {
                    bmiValue = bmi;
                  });
                  setState(() {
                    if (bmi < 18.5) {
                      bmiResult = "น้ำหนักคุณต่ำกว่ามาตราฐาน";
                    } else if (bmi < 22.9) {
                      bmiResult = "น้ำหนักปกติ";
                    } else if (bmi < 24.9) {
                      bmiResult = "คุณเป็นโรคอ้วนระยะที่ 1";
                    } else if (bmi < 29.9) {
                      bmiResult = "คุณเป็นโรคอ้วนระยะที่ 2";
                    } else if (bmi < 39.9) {
                      bmiResult = "คุณเป็นโรคอ้วนระยะที่ 3";
                    } else {
                      bmiResult = "คุณเป็นโรคอ้วนระยะที่ 4";
                    }
                  });
                },
                child: Text(
                  "คำนวณ BMI",
                  style: TextStyle(
                    color: Colors.white,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  fixedSize: Size(MediaQuery.of(context).size.width, 50),
                ),
              ),
              SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    weightCtrl.clear();
                    heightCtrl.clear();
                    bmiValue = 0;
                    bmiResult = "การแปลผล";
                  });
                },
                child: Text(
                  "ล้างข้อมูล",
                  style: TextStyle(
                    color: Colors.white,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey,
                  fixedSize: Size(MediaQuery.of(context).size.width, 50),
                ),
              ),
              SizedBox(height: 20),
              Container(
                width: MediaQuery.of(context).size.width,
                padding: EdgeInsets.symmetric(
                  vertical: 40,
                ),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(113, 199, 199, 199),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  children: [
                    Text(
                      "BMI",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      bmiValue.toStringAsFixed(2),
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.red,
                      ),
                    ),
                    Text(
                      bmiResult,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          )),
        ),
      ),
    );
  }
}
