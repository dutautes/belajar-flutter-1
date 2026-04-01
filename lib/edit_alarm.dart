import 'package:flutter/material.dart';

class EditAlarm extends StatefulWidget {
  const EditAlarm({super.key});

  @override
  State<EditAlarm> createState() => _EditAlarmState();
}

class _EditAlarmState extends State<EditAlarm> {
  bool isTrue = false;
  bool isTrue2 = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Edit Alarm"),
        backgroundColor: Colors.teal[300],
        leading: Icon(Icons.close),
        actions: [
          Icon(Icons.check),
          Padding(padding: EdgeInsetsGeometry.only(right: 20)),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.only(top: 100, bottom: 100),
            key: Key('text1'),
            child: Text(
              '02   50',
              style: TextStyle(fontSize: 40, color: Colors.black),
            ),
          ),
          Row(mainAxisAlignment: MainAxisAlignment.center),
          Column(
            children: [
              Card(
                // ulangi
                elevation: 10.0,
                child: ListTile(
                  minTileHeight: 60.0,
                  title: Text(("Repeat")),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min, // penting!
                    children: [Text('Everyday'), Icon(Icons.chevron_right)],
                  ),
                ),
              ),
              Card(
                // switch
                elevation: 10.0,
                child: ListTile(
                  minTileHeight: 60.0,
                  title: Text(("Skip The National Holidays")),
                  trailing: Switch(
                    value: isTrue,
                    onChanged: (value) {
                      setState(() {
                        isTrue = value;
                      });
                    },
                    activeColor: Colors.teal[400],
                  ),
                ),
              ),
              Card(
                // suara alarm
                elevation: 10.0,
                child: ListTile(
                  minTileHeight: 60.0,
                  title: Text(("Alarm Sound")),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min, // penting!
                    children: [
                      Text('After The Rain'),
                      Icon(Icons.chevron_right),
                    ],
                  ),
                ),
              ),
              Card(
                // label
                elevation: 10.0,
                child: ListTile(
                  minTileHeight: 60.0,
                  title: Text(("Label")),
                  trailing: Icon(Icons.chevron_right),
                ),
              ),
              Card(
                // tunda
                elevation: 10.0,
                child: ListTile(
                  minTileHeight: 60.0,
                  title: Text(("Delay")),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min, // penting!
                    children: [Text('10 Menit'), Icon(Icons.chevron_right)],
                  ),
                ),
              ),
              Card(
                // switch
                elevation: 10.0,
                child: ListTile(
                  minTileHeight: 60.0,
                  title: Text(("Bergetar ketika Berdering")),
                  trailing: Switch(
                    value: isTrue2,
                    onChanged: (value) {
                      setState(() {
                        isTrue2 = value;
                      });
                    },
                    activeColor: Colors.teal[400],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
