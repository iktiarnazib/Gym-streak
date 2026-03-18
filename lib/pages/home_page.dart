import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int number = 0;

  @override
  void initState() {
    loadNumber();
    super.initState();
  }

  //load number
  Future loadNumber() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      number = prefs.getInt('counter') ?? 0;
    });
  }

  //save number
  Future saveNumber() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setInt('counter', number);
  }

  Future decrement() async {
    if (number > 0) {
      setState(() {
        number--;
      });
    }
    saveNumber();
  }

  Future increment() async {
    setState(() {
      number++;
    });
    saveNumber();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Gym Streak', style: TextStyle(color: Colors.white)),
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
    );
  }
}
