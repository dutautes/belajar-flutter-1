import 'package:flutter/material.dart';
import 'package:flutter_app_1/list_alarm.dart';

class AlarmPage extends StatefulWidget {
  const AlarmPage({super.key});

  @override
  State<AlarmPage> createState() => _AlarmPageState();
}

class _AlarmPageState extends State<AlarmPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pinkAccent,
        title: Text("Set Your Alarm"),
        leading: Icon(Icons.alarm),
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsetsGeometry.only(top: 30),
            child: Center(
              child: Icon(Icons.alarm, size: 100, color: Colors.pinkAccent),
            ),
          ),
          Text(
            "11 : 36",
            style: TextStyle(
              fontSize: 40,
              fontWeight: FontWeight.bold,
              color: Colors.pinkAccent,
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(
                context,
              ); // kembali satu halaman ke halaman sebelumnya
            },
            child: Text("Set My Alarm"),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => ListAlarm()),
          );
        },
        backgroundColor: Colors.pinkAccent,
        child: Icon(Icons.list, color: Colors.pink[100], size: 50),
      ),
    );
  }
}
