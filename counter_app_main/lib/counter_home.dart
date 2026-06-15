import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int count = 0;
  void button_pressed(String value) {
    setState(() {
      if (value == "+") {
        count++;
      } else if (value == "-") {
        count--;
      } else if (value == "Reset") {
        count = 0;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 40),

            Text(
              "counter app",
              style: TextStyle(color: Colors.black, fontSize: 30),
            ),

            Text("$count", style: TextStyle(fontSize: 100, color: Colors.black)),

            SizedBox(height: 30),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,

              children: [
                SizedBox(
                  width: 70,
                  height: 70,
                  child: ElevatedButton(
                    onPressed: () {
                      button_pressed("-");
                    },
                    child: Text("-"),
                    style: ElevatedButton.styleFrom(
                      shape: CircleBorder(),
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white,
                      textStyle: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),

                SizedBox(width: 20),

                SizedBox(
                  width: 70,
                  height: 70,
                  child: ElevatedButton(
                    onPressed: () {
                      button_pressed("+");
                    },
                    child: Text("+"),
                    style: ElevatedButton.styleFrom(
                      shape: CircleBorder(),
                      backgroundColor: const Color.fromARGB(255, 0, 189, 82),
                      foregroundColor: Colors.white,
                      textStyle: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: 30),

            ElevatedButton(
              onPressed: () {
                button_pressed("Reset");
              },
              child: Text(
                "Reset",
                style: TextStyle(fontSize: 13, color: Colors.white),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 25, 0, 255),
                textStyle: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
