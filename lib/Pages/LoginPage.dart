import 'package:flutter/material.dart';
import 'package:flutter_application_3/Pages/SignUpPage.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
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
                          "Welcome",
                          style: TextStyle(
                          fontSize: 20,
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
                      onPressed:(){
                        Navigator.push(context,MaterialPageRoute(builder:(context) =>HomePage()),
                        );
                      }, 
                          child: Text("Sign In")),
                      Center(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text("Don't have an account?"),
                              TextButton(onPressed:(){ Navigator.push(context,MaterialPageRoute(builder:(context) =>SignUpPage()),
                        );}, child: Text("Sign Up"))
                          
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
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(
         "Welcome! You signed in.",
          style: TextStyle(fontSize: 24, color: Colors.purple),
        ),
      ),
    );
  }
}
