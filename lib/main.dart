import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int number = 0;

  Future decrement() async {
    if (number <= 0) {
    } else {
      setState(() {
        number--;
      });
    }
    return number;
  }

  int increment() {
    setState(() {
      number++;
    });
    return number;
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text('Gym Tracker', style: TextStyle(color: Colors.white)),
          backgroundColor: Colors.blue[700],
        ),
        body: Container(
          width: double.infinity,
          color: Colors.white60,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: () {
                  increment();
                },
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(100, 60),
                  backgroundColor: Colors.blue[300],
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Text(
                  '+',
                  style: TextStyle(fontSize: 25, color: Colors.white),
                ),
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Gym Streak Counter:', style: TextStyle(fontSize: 20)),
                  if (number < 10)
                    Text(
                      ' $number',
                      style: TextStyle(
                        fontSize: 20,
                        color: Colors.blue[700],
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  if (number >= 10)
                    Text(
                      ' $number 🔥',
                      style: TextStyle(
                        fontSize: 20,
                        color: Colors.redAccent[700],
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                ],
              ),
              SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {
                  decrement();
                },
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(100, 60),
                  backgroundColor: Colors.blue[300],
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Text(
                  '-',
                  style: TextStyle(fontSize: 25, color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
