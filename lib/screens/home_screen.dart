import 'package:flutter/material.dart';
import 'package:flutter_application_1/bmi_main_copy.dart';
import 'package:flutter_application_1/calculator.dart';
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Widget> bodyWidget = [
    BMICalculator(),
    Calculator()
  ];
  int currentIndex=0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.black,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.grey,
        currentIndex: currentIndex,
        onTap: (int value) {
     setState(() {
    currentIndex = value;
      });
    },
        items: [
        BottomNavigationBarItem(icon: Icon(Icons.health_and_safety_outlined),label: "BMI"),
        BottomNavigationBarItem(icon: Icon(Icons.calculate),label: "calculator"),
      ]),
      appBar: AppBar(
        title: Text("BMI Calculator", style: TextStyle(color: Colors.white),),
        centerTitle: true,
        backgroundColor: Colors.black,
      ),
      body: bodyWidget[currentIndex],
    );
  }
}