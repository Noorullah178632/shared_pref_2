import 'package:shared_preferences/shared_preferences.dart';

class SharedPref {
  //to set shared preference login data
  Future<void> saveLoginData(String name, String email, String password) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('name', name); //setting value using key (name)
    await prefs.setString('email', email); //setting value using key (email)
    await prefs.setString(
      'password',
      password,
    ); //setting value using key (password)
  }

  //to get shared preference login data
  Future<Map<String, String?>> getLoginData() async {
    final prefs = await SharedPreferences.getInstance();
    return {
      "name": prefs.getString("name"), //getting values using key (name)
      "email": prefs.getString("email"), //getting value using key (email)
      "password": prefs.getString(
        "password",
      ), //getting value using key (password)
    };
  }

  Future<void> clearLoginData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}
