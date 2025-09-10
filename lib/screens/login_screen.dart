
import 'package:flutter/material.dart';
import 'package:flutter_application_1/calculator.dart';
import 'package:flutter_application_1/screens/home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<LoginScreen> {
  bool _isObsecure = true;
  @override
  Widget build(BuildContext context) {
    return  SafeArea(child: Scaffold(
      backgroundColor: Colors.blue,
      body: Column(
        children: [
          Expanded(flex: 1,
            child: Container(
              width: double.infinity,
              color: Colors.blue,
              
                child: Padding(
                  padding: const EdgeInsets.only(left: 10.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        SizedBox(height: 30,),
                        Text("Login",style: TextStyle(fontWeight:FontWeight.bold,color: Colors.white,fontSize: 24),),
                        SizedBox(height: 20,),
                        Text("Enter A Beautiful World",style: TextStyle(color: Colors.white,fontSize: 20),),
                      ],
                    ),
                ),
                ),
              ),
          
          
          Expanded(flex: 3,
            //child: Padding(
             // padding: const EdgeInsets.all(10.0),
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(topLeft: Radius.circular(10),topRight: Radius.circular(10)),
                ),
                
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      TextFormField(
                        decoration: InputDecoration(
                          labelText: "Email",
                          prefixIcon: Icon(Icons.email),
                          hintText: "Your Email",
                          fillColor: const Color.fromARGB(255, 169, 169, 170),
                        border: OutlineInputBorder()
                        ),
                      ),
                      SizedBox(height: 20,),
                      TextFormField(
                        obscureText: _isObsecure,
                        decoration: InputDecoration(
                          labelText: "Password",
                          prefixIcon: Icon(Icons.lock),
                          hintText: "Password",
                          fillColor: const Color.fromARGB(255, 169, 169, 170),
                        border: OutlineInputBorder(
                        ),
                        suffixIcon: IconButton(onPressed: (){setState(() {
                          _isObsecure = ! _isObsecure;
                        });}, icon: Icon(_isObsecure? Icons.visibility_off:Icons.visibility,)),
                        ),
                      ),
                      SizedBox(height: 10,),
                      TextButton(onPressed: (){}
                        , child: Text("forget password",style: TextStyle(color: Colors.blue),)),
                      SizedBox(height: 30,),
                      MaterialButton(onPressed:(){Navigator.pushReplacement(context, MaterialPageRoute(builder: (_)
                        {
                          return HomeScreen();
                        },),);
                      },child:Text("Login",style: TextStyle(color: Colors.white)),color: Colors.blue,minWidth: double.infinity,),
                      SizedBox(height: 30,),
                      
                         Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text("Don't Have An Account?"),
                            TextButton(onPressed: (){}, child: Text("Register Now"))
                          ],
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