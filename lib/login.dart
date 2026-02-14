import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:stud_dev/essentials/utils/data.dart';

import 'main.dart';

class Login extends StatefulWidget {
  const Login({Key? key}) : super(key: key);

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  String _user = " ";
  String _msg = " ";

  @override
  void initstate(){
    super.initState();
    MyData.init();
    _user = "None";
    _msg = "None";
  }

  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text("Login Page"),
          Center(
              child: Text(_user+" : "+_msg),
          ),
          Padding(padding: EdgeInsets.fromLTRB(0, 10, 0, 0),
          child: FloatingActionButton.extended(onPressed:(){
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => MyApp(),
              ),
            );
          }, label: Text("Main Page"),icon: Icon(Icons.arrow_forward_ios_rounded)),
          )
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: FloatingActionButton.extended(
        elevation: 10,
        onPressed: (){
          setState(() {
            _user = MyData.getUser() ?? "None";
            _msg = MyData.getMsg() ?? "None";
          });
        }, label: Text("Click"),
      ),
    );
  }
}
