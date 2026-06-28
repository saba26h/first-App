import 'package:flutter/material.dart';
import 'package:marquee/marquee.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  TextEditingController controller1 = TextEditingController();
  TextEditingController controller2 = TextEditingController();

  final String user = 'saba';
  final String pass = '123';
  bool ok = false;

  void change() {
    setState(() {
      String name = controller1.text.toString();
      String pa = controller2.text.toString();
      if (user == name && pass == pa) {
        ok = true;
      } else {
        ok = false;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amberAccent,
        title: SizedBox(
          height: 30,
          child: Marquee(
            text: "اهلا اسمي صبا عمري 19 سنة اولى ب هندسة الحاسوب",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            scrollAxis: Axis.horizontal,
            blankSpace: 50.0,
            velocity: 30.0,
            startPadding: 10.0,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20)),
          Spacer(
            flex: 1,
          ),
          TextField(
            controller: controller1,
            decoration: InputDecoration(
              labelText: "Input username:",
              hintText: "Input username:",
              border: OutlineInputBorder(),
            ),
          ),
          Spacer(
            flex: 1,
          ),
          TextField(
            controller: controller2,
            obscureText: true,
            decoration: InputDecoration(
              labelText: "Input password:",
              hintText: "Input password:",
              border: OutlineInputBorder(),
            ),
          ),
          Spacer(
            flex: 1,
          ),
          ElevatedButton(
              onPressed: () {
                change();
                if (ok == true) Navigator.pushNamed(context, '/p1');
              },
              child: Text("Open Page")),
          Spacer(
            flex: 9,
          ),
        ],
      ),
    );
  }
}
