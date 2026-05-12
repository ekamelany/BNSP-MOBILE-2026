import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'home_page.dart';

class LoginPage extends StatefulWidget {

  @override
  State<LoginPage> createState() =>
      _LoginPageState();
}

class _LoginPageState
    extends State<LoginPage> {

  TextEditingController username =
      TextEditingController();

  TextEditingController password =
      TextEditingController();

  // ====================
  // LOGIN
  // ====================

  void login() async {

    SharedPreferences prefs =
        await SharedPreferences.getInstance();

    // AMBIL DATA
    String user =
        prefs.getString("username") ?? "mela";

    String pass =
        prefs.getString("password") ?? "mela";

    // CEK LOGIN
    if(
    username.text == user &&
        password.text == pass
    ){

      Navigator.push(

        context,

        MaterialPageRoute(
          builder: (context) => HomePage(),
        ),

      );

    } else {

      ScaffoldMessenger.of(context).showSnackBar(

        SnackBar(
          content: Text(
            "Username atau Password Salah",
          ),
        ),

      );

    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: Colors.teal,

      body: SingleChildScrollView(
      child: Container(

        height: MediaQuery.of(context).size.height,

        child: Center(

        child: Padding(
          padding: EdgeInsets.all(25),

          child: Container(

            padding: EdgeInsets.all(25),

            decoration: BoxDecoration(

              color: Colors.white,

              borderRadius:
                  BorderRadius.circular(20),
            ),

            child: Column(

              mainAxisSize: MainAxisSize.min,

              children: [

                // ====================
                // ICON
                // ====================

                Icon(
                  Icons.assignment,
                  size: 90,
                  color: Colors.teal,
                ),

                SizedBox(height: 15),

                // ====================
                // JUDUL
                // ====================

                Text(

                  "Agenda Nusantara",

                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 40),

                // ====================
                // USERNAME
                // ====================

                TextField(

                  controller: username,

                  decoration: InputDecoration(
                    labelText: "Username",
                    border: OutlineInputBorder(),
                  ),
                ),

                SizedBox(height: 20),

                // ====================
                // PASSWORD
                // ====================

                TextField(

                  controller: password,
                  obscureText: true,

                  decoration: InputDecoration(
                    labelText: "Password",
                    border: OutlineInputBorder(),
                  ),
                ),

                SizedBox(height: 30),

                // ====================
                // BUTTON LOGIN
                // ====================

                SizedBox(

                  width: double.infinity,
                  height: 50,

                  child: ElevatedButton(

                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.teal,
                    ),

                    onPressed: login,

                    child: Text(

                      "Login",

                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                      ),
                    ),
                  ),
                ),

              ],
            ),
          ),
        ),
      ),
    ),
      ),
  );
}
}