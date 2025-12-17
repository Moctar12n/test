import 'package:flutter/material.dart';

import 'ContactPage.dart';

void main() {
  runApp(MaterialApp(
    home: HomePage(),
  ));
}

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => HomePageState();
}

final emailComtroller = TextEditingController();
final motdepasseComtroller = TextEditingController();

class HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("LOGIN PAGE")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(17),
              ),
              child: TextField(
                controller: emailComtroller,
                decoration: InputDecoration(
                  border: InputBorder.none,
                  labelText: "Email",
                ),
              ),
            ),

            SizedBox(height: 20),

            Container(
              padding: EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(17),
              ),
              child: TextField(
                controller: motdepasseComtroller,
                obscureText: true,
                decoration: InputDecoration(
                  border: InputBorder.none,
                  labelText: "Mot de passe",
                ),
              ),
            ),

            SizedBox(height: 30),

            ElevatedButton(
              onPressed: () {
                print("Authentification en cours...");
                print("email = ${emailComtroller.text}, password = ${motdepasseComtroller.text}");

                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(
                    builder: (context) => ContactPage(),
                  ),
                );
              },
              child: Text("Se connecter"),
            )
          ],
        ),
      ),
    );
  }
}

// ----------------------------------
//          NOUVELLE PAGE
// ----------------------------------

