import 'package:appli/contact.dart';
import 'package:flutter/material.dart';
class ContactDetail extends StatelessWidget {
  final Contact contact;

  const ContactDetail({super.key, required this.contact});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(contact.nom),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.person, size: 30),
                SizedBox(width: 10),
                Text(contact.nom, style: TextStyle(fontSize: 20)),
              ],
            ),

            SizedBox(height: 20),

            Row(
              children: [
                Icon(Icons.phone, size: 30),
                SizedBox(width: 10),
                Text(contact.tel, style: TextStyle(fontSize: 20)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
