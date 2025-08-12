import 'package:flutter/material.dart';
import 'SignUp.dart';

class SignIn extends StatelessWidget {
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 50),
              child: Align(
                alignment: Alignment.topCenter,
                child: Text("Welcome Back",
                style: TextStyle(color: Color.fromARGB(255, 12, 48, 13),
                fontSize: 24),),
              ),
            ),
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    margin: EdgeInsets.only(bottom: 10),
                    width: 300,
                    height: 200,
                    decoration: BoxDecoration(
                      image: DecorationImage(image: AssetImage("assets/1172.jpg",),
                      fit: BoxFit.cover),borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  Padding(
                     padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 8),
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
                        hintText: "Enter your password",
                        border: OutlineInputBorder()
                      ),
                    ),
                  ),
                   Container(
                    padding: EdgeInsets.all(10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          child: Row(
                            children: [
                              // Checkbox(
                              //   onChanged: (bool?value) {},
                              // ),
                              Text("Remember me")
                            ],
                          ),
                        ),
                        Text("Forgot password?")
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: SizedBox(
                      width: double.infinity,
                      height: 38,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color.fromARGB(255, 19, 109, 22),
                          foregroundColor: Colors.white,
                          elevation: 5
                        ),
                        onPressed: () {},
                        child: Text("Sign In"),
                      ),
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.all(10),
                    child: Text("Sign in with",
                    style: TextStyle(color: Color.fromARGB(255, 43, 42, 42),
                    fontWeight: FontWeight.bold),),
                  ),
                  Container(
                    margin: EdgeInsets.symmetric(vertical: 50),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("Don't have an account?"),
                        TextButton(
                          child: Text("Sign up",
                          style: TextStyle(color: Color.fromARGB(255, 4, 117, 8)),),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context)=>SignUp())
                            );
                          },
                        )
                        
                      ],
                    ),
                  )
                ],
              ),
            ),
        ]),
        );
      
  }
}