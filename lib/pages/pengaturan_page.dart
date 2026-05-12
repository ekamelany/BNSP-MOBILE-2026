import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'login_page.dart';

class PengaturanPage extends StatefulWidget {

  @override
  State<PengaturanPage> createState() =>
      _PengaturanPageState();
}

class _PengaturanPageState
    extends State<PengaturanPage> {

  TextEditingController passLama =
      TextEditingController();

  TextEditingController passBaru =
      TextEditingController();

  // =====================
  // SIMPAN PASSWORD
  // =====================

  void simpanPassword() async {
    print("📝 Masuk ke function simpanPassword()");
    
    SharedPreferences prefs =
        await SharedPreferences.getInstance();

    // PASSWORD LAMA
    String passwordLama =
        prefs.getString("password") ?? "mela";

    print("📦 Password di SharedPreferences : $passwordLama");
    print("⌨️ Input password lama : ${passLama.text}");
    print("⌨️ Input password baru : ${passBaru.text}");
    // CEK PASSWORD
    if(passLama.text == passwordLama){

      // SIMPAN PASSWORD BARU
      await prefs.setString(
        "password",
        passBaru.text,
      );

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "Password berhasil diganti",
          ),
        ),
      );

      // KOSONGKAN TEXTFIELD
      passLama.clear();
      passBaru.clear();

    } else {

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "Password lama salah",
          ),
        ),
      );

    }
  }

  // =====================
  // LOGOUT
  // =====================

  void logout() {

    Navigator.pushAndRemoveUntil(

      context,

      MaterialPageRoute(
        builder: (context) => LoginPage(),
      ),

          (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: Text("Pengaturan"),
      ),

      body: Padding(
        padding: EdgeInsets.all(20),

        child: Column(
          children: [

            // =====================
            // PASSWORD LAMA
            // =====================

            TextField(

              controller: passLama,
              obscureText: true,

              decoration: InputDecoration(
                labelText: "Password Lama",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 20),

            // =====================
            // PASSWORD BARU
            // =====================

            TextField(

              controller: passBaru,
              obscureText: true,

              decoration: InputDecoration(
                labelText: "Password Baru",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 20),

            // =====================
            // BUTTON SIMPAN
            // =====================

            SizedBox(
              width: double.infinity,

              child: ElevatedButton(

                onPressed: simpanPassword,

                child: Text("Simpan"),
              ),
            ),

            SizedBox(height: 15),

            // =====================
            // BUTTON LOGOUT
            // =====================

            SizedBox(
              width: double.infinity,

              child: ElevatedButton(

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                ),

                onPressed: logout,

                child: Text(

                  "Logout",

                  style: TextStyle(
                    color: Colors.white,
                  ),
                ),
              ),
            ),

            SizedBox(height: 40),

            // =====================
            // PROFILE
            // =====================

            CircleAvatar(
              radius: 40,

              child: Icon(
                Icons.person,
                size: 40,
              ),
            ),

            SizedBox(height: 10),

            Text(
              "Melany Eka",

              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            Text("NIM : 254107027014"),

          ],
        ),
      ),
    );
  }
}