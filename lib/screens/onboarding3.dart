import 'package:flutter/material.dart';


class Onboarding3 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(flex: 2, child: Image.asset('assets/on3.png', fit: BoxFit.cover)),
          Expanded(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Lorem Ipsum is simply dummy", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  SizedBox(height: 10),
                  Text("Lorem Ipsum is simply dummy text of the printing and typesetting industry."),
                  Spacer(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(children: [
                        CircleAvatar(radius: 4, backgroundColor: Colors.grey),
                        SizedBox(width: 5),
                        CircleAvatar(radius: 4, backgroundColor: Colors.grey),
                        SizedBox(width: 5),
                        CircleAvatar(radius: 4, backgroundColor: Colors.blue),
                      ]),
                      Row(children: [
                        TextButton(onPressed: () => Navigator.pushNamed(context, '/on2'), child: Text("Back")),
                        SizedBox(width: 10),
                        ElevatedButton(onPressed: () => Navigator.pushNamed(context, '/login'), child: Text("Get Started")),
                      ])
                    ],
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}