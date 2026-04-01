import 'package:flutter/material.dart';
import 'package:flutter_app_1/edit_alarm.dart';

class ListAlarm extends StatefulWidget {
  const ListAlarm({super.key});

  @override
  State<ListAlarm> createState() => _ListAlarmState();
}

class _ListAlarmState extends State<ListAlarm> {
  bool isTrue = false;
  bool isTrue2 = false;
  bool isTrue3 = false;
  bool isTrue4 = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal[300],
        leading: Icon(Icons.list, size: 30),
        title: Text('My Alarm List'),
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsetsGeometry.only(top: 15, left: 5, right: 5),
            child: Card(
              elevation: 10.0,
              child: InkWell(
                onTap: () {
                  debugPrint("card di tap");
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => EditAlarm()),
                  );
                },
                child: ListTile(
                  leading: Icon(Icons.alarm),
                  title: Text("02 : 50"),
                  subtitle: Text("Everyday"),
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
            ),
          ),
          Padding(
            padding: EdgeInsetsGeometry.only(top: 15, left: 5, right: 5),
            child: Card(
              elevation: 10.0,
              child: InkWell(
                onTap: () {
                  debugPrint("card di tap");
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => EditAlarm()),
                  );
                },
                child: ListTile(
                  leading: Icon(Icons.alarm),
                  title: Text("02 : 50"),
                  subtitle: Text("Everyday"),
                  trailing: Switch(
                    value: isTrue2,
                    onChanged: (value) {
                      setState(() {
                        isTrue2 = value;
                      });
                    },
                    activeColor: Colors.pinkAccent,
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsetsGeometry.only(top: 15, left: 5, right: 5),
            child: Card(
              elevation: 10.0,
              child: InkWell(
                onTap: () {
                  debugPrint("card di tap");
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => EditAlarm()),
                  );
                },
                child: ListTile(
                  leading: Icon(Icons.alarm),
                  title: Text("02 : 50"),
                  subtitle: Text("Everyday"),
                  trailing: Switch(
                    value: isTrue3,
                    onChanged: (value) {
                      setState(() {
                        isTrue3 = value;
                      });
                    },
                    activeColor: Colors.blueAccent,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
