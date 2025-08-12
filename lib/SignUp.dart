import 'package:flutter/material.dart';
import 'SignIn.dart';


class SignUp extends StatelessWidget {
 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 30),
              child: Align(
                alignment: Alignment.topCenter,
                child: Text("Get Started",
                style: TextStyle(color: Color.fromARGB(255, 5, 99, 8),
                fontSize: 24, fontWeight: FontWeight.bold),),
              ),
            ),
           
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 300,
                    height: 200,
                    margin: EdgeInsets.only(bottom: 20),
                    decoration: BoxDecoration(
                      image: DecorationImage(image: AssetImage("assets/16845.jpg"),
                      fit: BoxFit.cover, ),borderRadius: BorderRadius.circular(10)
                      
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: TextFormField(
                      decoration: InputDecoration(
                        labelText: "Full Name",
                        hintText: "Enter your full name",
                        border: OutlineInputBorder()
                      ),

                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.all(8),
                    child: TextFormField(
                      decoration: InputDecoration(
                        labelText: "Email",
                        hintText: "Enter your email address",
                        border: OutlineInputBorder()
                      ),
                      keyboardType: TextInputType.emailAddress,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: TextFormField(
                      obscureText: true,
                      decoration: InputDecoration(
                        labelText: "Password",
                        hintText: "Enter your passowrd",
                        border: OutlineInputBorder()
                      ),
                    ),
                  ),
                  
                  Container(
                    padding: EdgeInsets.all(8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text("I agree to the processing of"),
                        Text(" Personal Data",
                        style: TextStyle(color: Color.fromARGB(255, 28, 112, 31)),)
                      ],
                    ),
                  ),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color.fromARGB(255, 19, 109, 22),
                          foregroundColor: Colors.white,
                          elevation: 5
                        ),
                        onPressed: () {},
                        child: Text("Sign in",
                        style: TextStyle(fontSize: 20),),
                      ),
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.symmetric(vertical: 25),
                    child: Text("Sign up with"),
                    ),
                  Container(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("Already have an account? "),
                        TextButton(
                          child: Text("Sign in",
                          style: TextStyle(color: Color.fromARGB(255, 4, 117, 8)),),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context)=> SignIn())
                            );
                          },
                        )
                      ],
                    ),
                  )
                ],
              ),
            ),
          ],
        ),

  );
  }
}