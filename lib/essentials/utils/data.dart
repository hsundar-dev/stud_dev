import 'package:shared_preferences/shared_preferences.dart';

class MyData{
  static late SharedPreferences _perfs;
  static Future init() async =>
    _perfs = await SharedPreferences.getInstance();
  static Future setUser(String user) async {
    print("User seted");
    await _perfs.setString("user", user);
    print(user);
  }
  static Future setMsg(String msg) async {
    await _perfs.setString("message", msg);
    print(msg);
  }
  static String? getUser() => _perfs.getString("user");
  static String? getMsg() => _perfs.getString("message");

  static Future delPerfs() async => await _perfs.clear();

}