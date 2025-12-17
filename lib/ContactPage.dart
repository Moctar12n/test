import 'package:flutter/material.dart';

class ContactPage extends StatelessWidget {
  const ContactPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Contacts"),
        backgroundColor: Colors.deepPurple,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          ContactCard(
            nom: "Traoré",
            prenom: "Adama",
            numero: "76600000",
            imagePath: 'assets/images/directeur.png',
          ),
          ContactCard(
            nom: "Diallo",
            prenom: "Moussa",
            numero: "75554433",
            imagePath: 'assets/images/directeur.png',
          ),
          ContactCard(
            nom: "Coulibaly",
            prenom: "Aminata",
            numero: "70001122",
            imagePath: 'assets/images/personnes.png',
          ),
        ],
      ),
    );
  }
}

class ContactCard extends StatelessWidget {
  final String nom;
  final String prenom;
  final String numero;
  final String imagePath; // nouveau paramètre

  const ContactCard({
    super.key,
    required this.nom,
    required this.prenom,
    required this.numero,
    required this.imagePath, // nouveau paramètre
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(
          radius: 25,
          backgroundImage: AssetImage(imagePath), // utilise l'image
        ),
        title: Text("$prenom $nom"),
        subtitle: Text("Téléphone : $numero"),
      ),
    );
  }
}

