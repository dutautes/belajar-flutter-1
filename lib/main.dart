import 'package:flutter/material.dart';
import 'package:flutter_app_1/alarm.dart';
import 'package:flutter_app_1/edit_alarm.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'My Flutter App'),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        title: Text(widget.title),
        leading: Icon(Icons.circle_notifications),
      ),
      body:
          //multichild widget, menampung banyak widget
          Column(
            children: [
              Padding(
                padding: EdgeInsets.only(top: 30),
                key: Key('text1'),
                child: Text(
                  '10 : 42 WIB',
                  style: TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue[200],
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: EdgeInsetsGeometry.only(right: 5, top: 10),
                    child: ElevatedButton(
                      onPressed: () {
                        debugPrint('Tombol alarm ditekan!');

                        // pindah halaman ke alarm page
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => AlarmPage()),
                        );
                      },
                      child: Text('Buat Alarm'),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsetsGeometry.only(left: 5, top: 10),
                    child: ElevatedButton(
                      onPressed: () {
                        debugPrint("Stopwatch belum tersedia!");
                      },
                      child: Text('Stopwatch'),
                    ),
                  ),
                ],
              ),
            ],
          ),

      // single widget
      // Center(
      //   child: ElevatedButton(
      //     onPressed: () {
      //       print('Button clicked!');
      //     },
      //     child: Text('Click me!'),
      //   ),
    );
  }
}
