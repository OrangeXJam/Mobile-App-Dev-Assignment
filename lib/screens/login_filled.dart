import 'package:flutter/material.dart';

class LoginFilledScreen extends StatefulWidget {
  @override
  State<LoginFilledScreen> createState() => _LoginFilledScreenState();
}

class _LoginFilledScreenState extends State<LoginFilledScreen> {
  bool rememberMe = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(       // <-- FIX OVERFLOW
          padding: EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 40),

              Text("Hello", style: TextStyle(fontSize: 34, fontWeight: FontWeight.bold)),
              Text("Again!", style: TextStyle(fontSize: 34, fontWeight: FontWeight.bold, color: Colors.blue)),
              SizedBox(height: 10),
              Text("Welcome back you've been missed"),
              SizedBox(height: 30),

              TextField(
                decoration: InputDecoration(
                  labelText: "Username",
                  border: OutlineInputBorder(),
                ),
              ),

              SizedBox(height: 15),

              TextField(
                obscureText: true,
                decoration: InputDecoration(
                  labelText: "Password",
                  border: OutlineInputBorder(),
                ),
              ),

              Row(
                children: [
                  Checkbox(
                    value: rememberMe,
                    onChanged: (val) {
                      setState(() {
                        rememberMe = val ?? false;
                      });
                    },
                  ),
                  Text("Remember me"),
                  Spacer(),
                  TextButton(
                    onPressed: () {},
                    child: Text("Forgot the password?"),
                  )
                ],
              ),

              ElevatedButton(
                onPressed: () {},
                child: Center(child: Text("Login")),
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(double.infinity, 50),
                ),
              ),

              SizedBox(height: 20),
              Center(child: Text("or continue with")),
              SizedBox(height: 10),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  OutlinedButton(onPressed: () {}, child: Text("Facebook")),
                  SizedBox(width: 10),
                  OutlinedButton(onPressed: () {}, child: Text("Google")),
                ],
              ),

              SizedBox(height: 40),
              Center(child: Text("don't have an account? Sign Up")),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
