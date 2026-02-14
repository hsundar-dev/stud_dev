import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:stud_dev/essentials/info.dart';
import 'package:stud_dev/essentials/utils/data.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
      home: Info())
  );
}

class MyApp extends StatefulWidget {
  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late TextEditingController _textcontrol;
  String _message = "Hello World!";
  String _name = "";

  @override
  void initState() {
    MyData.init();
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
    ]);
    super.initState();
    _name;
    _message = MyData.getUser() ?? "None";
    _textcontrol = TextEditingController();
  }

  void _postMessage(String name) async {
    const url = "https://flask01-9mouonfci-gowtham2004.vercel.app/";
    Map<String, String> headers = {
      'Content-Type': 'application/json',
    };
    String body = json.encode({
      'name': name,
    });
    var response = await http.post(
      Uri.parse(url),
      headers: headers,
      body: body,
    );
    print(response.statusCode);
    if (response.statusCode == 200) {
      var lang = jsonDecode(response.body);
      print(lang['response']);
        setState(() {
          if(lang['response'] != Null) {
            _message = lang['response'];
          }
        });
        print(response.body);
      }
    else {
        print("ERROR");
      }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Vercel API'),
        actions: [
          FloatingActionButton.extended(
              onPressed:(){
            MyData.delPerfs();
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => Info(),
              ),
            );
          },
            label: Text("Logout",style: TextStyle(color: Colors.black),),
            elevation: 0,
            icon: Icon(Icons.logout,color: Colors.black),

          )
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Container(
                padding: EdgeInsets.all(65),
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text("The language Known by "+_message,style: TextStyle(color: Colors.white),)
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                height: 50,
                width: 375,
                padding: EdgeInsets.fromLTRB(10, 0, 10, 0),
                decoration: BoxDecoration(
                  color: Colors.black12,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: TextField(
                  controller: _textcontrol,
                  decoration: InputDecoration(
                    hintText: 'Enter name',
                    ),
                  ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: TextButton(onPressed:(){
                  String value = _textcontrol.text;
                  setState(() {
                    _name = value;
                  });
                  _postMessage(value);
                }, child: Text("SUBMIT",style: TextStyle(color: Colors.white),)),
              ),
            )
          ],
        )
      ),
    );
  }
}
