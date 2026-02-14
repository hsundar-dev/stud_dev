import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:stud_dev/login.dart';
import 'package:stud_dev/main.dart';
import 'carousel.dart';
import 'package:stud_dev/essentials/utils/data.dart';

class Info extends StatefulWidget {
  @override
  State<Info> createState() => _InfoState();
}

class _InfoState extends State<Info> {
  @override
  void initState() {
    MyData.init();
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
    ]);
  }

  Widget build(BuildContext context) {
    return Scaffold(
        body: WallpaperCarousel(),
      floatingActionButton: Padding(
        padding: const EdgeInsets.fromLTRB(10, 0, 115, 100),
        child: FloatingActionButton.extended(
          //extendedPadding: EdgeInsets.fromLTRB(10, 0, 20, 0),
          onPressed: (){
            var value = MyData.getUser() ?? "None";
            if(value == "None"){
              MyData.setUser("hello");
              MyData.setMsg("New user added");
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => Login(),
                ),
              );
            }
            else{
              MyData.setMsg("Already a User");
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => MyApp(),
                ),
              );
            }
          },
          icon: Icon(Icons.arrow_forward_ios_rounded),
          label: Text("Let's Go"),
          hoverElevation: 10,
          elevation: 10,
        ),
      ),
      );
  }
}

//WallpaperCarousel(),
