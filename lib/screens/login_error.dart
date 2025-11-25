import 'package:flutter/material.dart';

class LoginErrorScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 60),

            Text("Hello", style: TextStyle(fontSize: 34, fontWeight: FontWeight.bold)),
            Text("Again!", style: TextStyle(fontSize: 34, fontWeight: FontWeight.bold, color: Colors.blue)),
            SizedBox(height: 10),
            Text("Welcome back you've been missed"),
            SizedBox(height: 30),

            // Username with error
            TextField(
              decoration: InputDecoration(
                labelText: "Username",
                errorText: "Invalid Username",
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.red),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.red),
                ),
              ),
            ),

            SizedBox(height: 15),

            // Password normal
            TextField(
              obscureText: true,
              decoration: InputDecoration(
                labelText: "Password",
                border: OutlineInputBorder(),
              ),
            ),

            Row(
              children: [
                Checkbox(value: true, onChanged: (_) {}),
                Text("Remember me"),
                Spacer(),
                TextButton(onPressed: () {}, child: Text("Forgot the password?"))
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

            Spacer(),
            Center(child: Text("don't have an account? Sign Up"))
          ],
        ),
      ),
    );
  }
}
