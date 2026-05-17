import 'package:flutter/material.dart';
import 'package:flutter_health_calculator_app/views/about_ui.dart';
import 'package:flutter_health_calculator_app/views/bmi_ui.dart';
import 'package:flutter_health_calculator_app/views/bmr_ui.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class HomeUi extends StatefulWidget {
  const HomeUi({super.key});

  @override
  State<HomeUi> createState() => _HomeUiState();
}

class _HomeUiState extends State<HomeUi> {
  int selectIndexItem = 1;
  List showInbody = [
    BMIUi(),
    AboutUi(),
    BMRUi(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red,
        title: Text(
          'Body Health Calculator',
          style: TextStyle(
            color: Colors.white,
          ),
        ),
        centerTitle: true,
      ),
      bottomNavigationBar: BottomNavigationBar(
        onTap: (paramValue) {
          setState(() {
            selectIndexItem = paramValue;
          });
        },
        currentIndex: selectIndexItem,
        selectedItemColor: Colors.red,
        unselectedItemColor: Colors.grey,
        items: [
          BottomNavigationBarItem(
            icon: Icon(
              Icons.person,
            ),
            label: 'BMI',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.home,
            ),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              FontAwesomeIcons.heartCircleBolt,
            ),
            label: 'BMR',
          ),
        ],
      ),
      body: showInbody[selectIndexItem],
    );
  }
}
