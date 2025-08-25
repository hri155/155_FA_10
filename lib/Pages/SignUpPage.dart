import 'package:flutter/material.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:Stack(children:[
        Positioned.fill(
          child: Image.asset("Images/image.jpg",
          fit:BoxFit.cover,
          ),
          ),
          Positioned(
            top:40,
            left:10,
            child: IconButton(
              onPressed: (){
                Navigator.pop(context);
              }, 
              icon: Icon(Icons.arrow_back_ios_new,color:Colors.white),
              ),
          ),
          Center(
            child: Column(
              children:[
                Expanded(
                  flex:1,
                  child:SizedBox(
                    height:100,
                  ),
                ),
                
                Expanded(
                  flex:4,
                  child: Container(
                    padding:EdgeInsets.all(20),
                    decoration:BoxDecoration(
                      color:Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(20),
                        topRight: Radius.circular(20),
                      )
                    
                    ),
                    child:Column(
                      children: [
                        Text(
                          "Get Started",
                          style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                          color: Colors.purple,
                        ),
                        ),
                        SizedBox(height:30),
                        TextField(
                          decoration: InputDecoration(
                            labelText:"Email",
                            border:OutlineInputBorder(
                              borderRadius: BorderRadius.circular(20),
                            )
                          ),

                        ),
                        SizedBox(
                          height:20,
                        ),
                        TextField(
                            decoration: InputDecoration(
                            labelText:"Password",
                            border:OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                            )
                          ),

                        ),
                        SizedBox(
                          height:20,
                        ),
                        TextField(
                            decoration: InputDecoration(
                            labelText:"Confirm Password",
                            border:OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                            )
                          ),

                        ),
                        SizedBox(height:30),
                        ElevatedButton(
                            style:ElevatedButton.styleFrom(
                            backgroundColor:Colors.purple,
                            foregroundColor: Colors.white,
                            minimumSize: Size(200, 50),
                            shape:RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                        ),

                      ),
                      onPressed:(){}, 
                          child: Text("Sign Up")),
                       Center(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text("Already have an account?"),
                              TextButton(onPressed:(){Navigator.pop(context);}, 
                              child: Text("Sign In"))
                          
                          ],
                          ),
                        ),
                      ],
                      ),
                  
                    
                  ),
                )
              ]
            ),
          )
      ] ,
      ),
    );
  }
  
}


