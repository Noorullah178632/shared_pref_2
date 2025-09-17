import 'package:flutter/material.dart';
import 'package:shared_preference/shared_pref.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({super.key});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  String? name;
  String? email;
  String? password;
  @override
  void initState() {
    // TODO: implement initState

    super.initState();
    loadData();
  }

  //make a function for load data
  Future<void> loadData() async {
    final data = await SharedPreferences.getInstance();
    setState(() {
      name = data.getString("name");
      email = data.getString("email");
      password = data.getString("password");
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Detail Screen")),
      body: Center(
        child: name == null
            ? CircularProgressIndicator()
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Name: $name"),
                  Text("Email: $email"),
                  Text("Password: $password"),
                ],
              ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          SharedPref().clearLoginData().then(
            (value) => ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  "your Data has been clear from shared preference",
                ),
                backgroundColor: Colors.green,
                duration: Duration(seconds: 5),
              ),
            ),
          );
        },
        child: Icon(Icons.clear_all),
      ),
    );
  }
}
