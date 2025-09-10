import 'package:flutter/material.dart';

class ResultPage extends StatelessWidget {
  final double bmi;

  ResultPage({required this.bmi});

  String getResultText() {
    if (bmi < 18.5) {
      return "Underweight";
    } else if (bmi >= 18.5 && bmi < 24.9) {
      return "Normal";
    } else if (bmi >= 25 && bmi < 29.9) {
      return "Overweight";
    } else {
      return "Obese";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Your Result",style: TextStyle(color: Colors.white),),
        centerTitle: true,
        backgroundColor: Colors.black,
      ),
      body: Container(
        color: Colors.black,
        width: double.infinity,
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "BMI: ${bmi.toStringAsFixed(1)}",
              style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold,color: Colors.white),
            ),
            SizedBox(height: 20),
            Text(
              getResultText(),
              style: TextStyle(fontSize: 28, color: Colors.pink),
            ),
            SizedBox(height: 40),
            MaterialButton(onPressed: (){Navigator.pop(context); 
      },
      child: Text("Re-Calculate",style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white),),color: Colors.pink),
              
           
          ],
        ),
      ),
    );
  }
}
