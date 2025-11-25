import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool rememberMe = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 60),

              Text(
                "Hello",
                style: TextStyle(fontSize: 34, fontWeight: FontWeight.bold),
              ),
              Text(
                "Again!",
                style: TextStyle(fontSize: 34, fontWeight: FontWeight.bold, color: Colors.blue),
              ),

              SizedBox(height: 10),
              Text("Welcome back you've been missed"),
              SizedBox(height: 30),

              // Username
              TextField(decoration: InputDecoration(labelText: "Username")),
              SizedBox(height: 15),

              // Password
              TextField(
                decoration: InputDecoration(labelText: "Password"),
                obscureText: true,
              ),

              SizedBox(height: 10),

              // Row: Remember me + forgot password
              Row(
                children: [
                  Checkbox(
                    value: rememberMe,
                    onChanged: (value) {
                      setState(() => rememberMe = value!);
                    },
                  ),
                  Text("Remember me"),
                  Spacer(),
                  TextButton(
                      onPressed: () {},
                      child: Text("Forgot the password?")
                  ),
                ],
              ),

              SizedBox(height: 20),

              // Login button
              ElevatedButton(
                onPressed: () => Navigator.pushNamed(context, '/login-filled'),
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(double.infinity, 50),
                ),
                child: Center(child: Text("Login")),
              ),

              SizedBox(height: 20),
              Center(child: Text("or continue with")),
              SizedBox(height: 10),

              // Social buttons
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
