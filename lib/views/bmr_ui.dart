// ignore_for_file: sort_child_properties_last

import 'package:flutter/material.dart';

class BMRUi extends StatefulWidget {
  const BMRUi({super.key});

  @override
  State<BMRUi> createState() => _BMRUiState();
}

class _BMRUiState extends State<BMRUi> {
  String genderStatus = 'ชาย';
  int selectIndexItem = 2;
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
                'คำนวณหาค่าแคลอรี่ที่ร่างกายต้องการในแต่ละวัน (BMR)',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 20),
              Image.asset('assets/images/bmr.png',
                  width: 140, height: 140, fit: BoxFit.cover),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "เพศ",
                ),
              ),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        setState(() {
                          genderStatus = 'ชาย';
                        });
                      },
                      child: Text(
                        "ชาย",
                        style: TextStyle(
                          color: genderStatus == 'ชาย'
                              ? Colors.white
                              : Colors.black,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: genderStatus == 'ชาย'
                            ? const Color.fromARGB(255, 80, 174, 250)
                            : Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5),
                        ),
                        fixedSize: Size(
                          double.infinity,
                          50,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        setState(() {
                          genderStatus = 'หญิง';
                        });
                      },
                      child: Text(
                        "หญิง",
                        style: TextStyle(
                          color: genderStatus == 'ชาย'
                              ? Colors.black
                              : Colors.white,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: genderStatus == 'ชาย'
                            ? Colors.white
                            : const Color.fromARGB(255, 255, 100, 151),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5),
                        ),
                        fixedSize: Size(
                          double.infinity,
                          50,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "น้ำหนัก (kg.)",
                ),
              ),
              TextField(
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
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  hintText: "กรุณากรอกส่วนสูง",
                ),
              ),
              SizedBox(height: 10),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "อายุ (ปี)",
                ),
              ),
              TextField(
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  hintText: "กรุณากรอกอายุ",
                ),
              ),
              SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {},
                child: Text(
                  "คำนวณ BMR",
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
                onPressed: () {},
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
                      "BMR",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "0.00",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.red,
                      ),
                    ),
                    Text(
                      "kcal/day",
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
