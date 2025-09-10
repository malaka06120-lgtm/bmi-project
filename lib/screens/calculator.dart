import 'package:flutter/material.dart';


class Calculator extends StatefulWidget {
  const Calculator({super.key});

  @override
  State<Calculator> createState() => _CalculatorState();
}

class _CalculatorState extends State<Calculator> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: Column(
        children: [
          Expanded(
            flex: 2,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.teal,
                borderRadius: BorderRadius.only(bottomLeft:Radius.circular(12),bottomRight: Radius.circular(12))
              ),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: TextFormField(
                      decoration: InputDecoration(
                    hintText: "Num1",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(5)),
                      borderSide: BorderSide(
                        color: Colors.black,
                        width: 2.0,
                      )
                    ),
                                    ),
                                  ),
                  ),
              SizedBox(height: 14),
              Padding(
                padding: const EdgeInsets.all(10.0),
                child: TextFormField(
                  decoration: InputDecoration(
                    hintText: "Num2",
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
                ],
              )
              
            ),
          ),
          Expanded(flex: 1,
            child: Container(
            color: Colors.white,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  color: Colors.teal,
                  width: 20,
                  height: 10,
                ),
                //SizedBox(width: 50),
                Text("Result=o"),
                //SizedBox(width: 50),
                Container(
                  color: Colors.teal,
                  width: 20,
                  height: 10,
                ),
              ],
            ),
          ),
          ),
          Expanded(
            flex:2,
            child:  Container(
            decoration: BoxDecoration(
                color: Colors.teal,
                borderRadius: BorderRadius.only(topLeft:Radius.circular(12),topRight: Radius.circular(12))
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                
                children: [
                  
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: FloatingActionButton(onPressed:(){},child: Text("+",style: TextStyle(color: Colors.black)),backgroundColor: Colors.white,),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: FloatingActionButton(onPressed:(){},child: Text("-",style: TextStyle(color: Colors.black)),backgroundColor: Colors.white),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: FloatingActionButton(onPressed:(){},child: Text("x",style: TextStyle(color: Colors.black),),backgroundColor: Colors.white),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: FloatingActionButton(onPressed:(){},child: Text("/",style: TextStyle(color: Colors.black)),backgroundColor: Colors.white),
                  ),
                  
                ]
              ),
          ),
          ),
        ],
      ),
    );
  }
}