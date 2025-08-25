import 'package:flutter/material.dart';
import 'package:flutter_application_3/Pages/LoginPage.dart';

class welcomePage extends StatelessWidget {
  welcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context)
        .size; 
    final height = size.height;
    //final width = size.width;

    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              "Images/image.jpg",
              fit: BoxFit.cover,
            ),
          ),
          Center(
            child: Column(
              children: [
                SizedBox(
                  height: height * 0.4,
                ),
                Text(
                  "Welcome Back",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(
                  height: height * 0.015,
                ),
                Text(
                  "Enter your details",
                  style: TextStyle(
                    fontSize: 22,
                    color: Colors.white,
                  ),
                ),
                SizedBox(
                  height:height*0.4,
                ),
                ElevatedButton(
                  style:ElevatedButton.styleFrom(
                    backgroundColor:Colors.purple,
                    foregroundColor: Colors.white,
                    minimumSize: Size(200, 50),
                    shape:RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),

                  ),
                  onPressed:(){
                    Navigator.push(context,MaterialPageRoute(builder:(context) =>LoginPage()),
                    );
                  }, child: Text("Next"))
              ],
            ),
          )
        ],
      ),
    );
  }
}