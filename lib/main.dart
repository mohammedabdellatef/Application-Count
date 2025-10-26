import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';

void main() {
  runApp(
    DevicePreview(
      enabled: true, 
      builder: (context) => count(),
    ),
  );
}

// ignore: camel_case_types
class count extends StatefulWidget {
  const count({super.key});

  @override
  State<count> createState() => _countState();
}

class _countState extends State<count> {
  int teamA = 0;

  int teamB = 0;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      useInheritedMediaQuery: true, // مهم عشان الباكيج تشتغل صح
      debugShowCheckedModeBanner: false,
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.orange,
          title: Center(
            child: Text(" points counter", style: TextStyle(fontSize: 25)),
          ),
        ),

        body: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  children: [
                    Text("Team A", style: TextStyle(fontSize: 30)),
                    Text('$teamA', style: TextStyle(fontSize: 110)),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        minimumSize: Size(140, 50),
                      ),
                      onPressed: () {
                        setState(() {
                          teamA++;
                        });
                      },

                      child: Text(
                        "ADD 1 POINT ",
                        style: TextStyle(color: Colors.black, fontSize: 15),
                      ),
                    ),
                    SizedBox(height: 20),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        minimumSize: Size(140, 50),
                      ),

                      onPressed: () {
                        setState(() {
                          teamA += 2;
                        });
                      },

                      child: Text(
                        "ADD 2 POINT ",
                        style: TextStyle(color: Colors.black, fontSize: 15),
                      ),
                    ),
                    SizedBox(height: 20),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        minimumSize: Size(140, 50),
                      ),
                      onPressed: () {
                        setState(() {
                          teamA += 3;
                        });
                      },
                      child: Text(
                        "ADD 3 POINT ",
                        style: TextStyle(color: Colors.black, fontSize: 15),
                      ),
                    ),
                  ],
                ),

                SizedBox(
                  height: 450,
                  child: VerticalDivider(width: 5, indent: 20, endIndent: 20),
                ),

                Column(
                  children: [
                    Text("Team B", style: TextStyle(fontSize: 30)),
                    Text("$teamB", style: TextStyle(fontSize: 110)),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        minimumSize: Size(140, 50),
                      ),
                      onPressed: () {
                        setState(() {
                          teamB++;
                        });
                      },
                      child: Text(
                        "ADD 1 POINT ",
                        style: TextStyle(color: Colors.black, fontSize: 15),
                      ),
                    ),
                    SizedBox(height: 20),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        minimumSize: Size(140, 50),
                      ),
                      onPressed: () {
                        setState(() {
                          teamB += 2;
                        });
                      },
                      child: Text(
                        "ADD 2 POINT ",
                        style: TextStyle(color: Colors.black, fontSize: 15),
                      ),
                    ),
                    SizedBox(height: 20),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        minimumSize: Size(140, 50),
                      ),
                      onPressed: () {
                        setState(() {
                          teamB += 3;
                        });
                      },
                      child: Text(
                        "ADD 3 POINT ",
                        style: TextStyle(color: Colors.black, fontSize: 15),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
              onPressed: () {
                setState(() {
                  teamA = 0;
                  teamB = 0;
                });
              },
              child: Text(
                "Clear",
                style: TextStyle(color: Colors.black, fontSize: 25),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
