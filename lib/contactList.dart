import 'package:appli/contact.dart';
import 'package:flutter/material.dart';

class Contactlist extends StatefulWidget {
  const Contactlist({super.key});

  @override
  State<Contactlist> createState() => _Contactlist();
}

class _Contactlist extends State<Contactlist> {
  List<Contact> contacts = [
    Contact(nom: "Moctar", tel: "70707070"),
    Contact(nom: "Awa", tel: "91919191"),
    Contact(nom: "Issa", tel: "40404040"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Liste de contacts"),
      ),
      body: ListView.builder(
        itemCount: contacts.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: Icon(Icons.person),
            title: Text(contacts[index].nom),
            subtitle: Text(contacts[index].tel),
          );
        },
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  final List<Contact> contacts = [
    Contact(nom: "Moctar", tel: "70707070"),
    Contact(nom: "Awa", tel: "91919191"),
    Contact(nom: "Issa", tel: "40404040"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Contacts")),
      body: ListView.builder(
        itemCount: contacts.length,
        itemBuilder: (context, index) {
          final c = contacts[index];
          return ListTile(
            leading: Icon(Icons.person),
            title: Text(c.nom),
            subtitle: Text(c.tel),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ContactDetail(contact: c),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class ContactDetail extends StatelessWidget {
  final Contact contact;
  const ContactDetail({super.key, required this.contact});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(contact.nom),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Nom: ${contact.nom}', style: Theme.of(context).textTheme.titleLarge),
            SizedBox(height: 8),
            Text('Téléphone: ${contact.tel}', style: Theme.of(context).textTheme.titleMedium),
          ],
        ),
      ),
    );
  }
}
