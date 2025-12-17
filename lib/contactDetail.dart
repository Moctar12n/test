import 'package:flutter/material.dart';

class Contact {
  final String id;
  final String name;
  final String phone;
  final String email;
  final String address;
  final String? imageUrl;
  final String? notes;

  Contact({
    required this.id,
    required this.name,
    required this.phone,
    required this.email,
    required this.address,
    this.imageUrl,
    this.notes,
  });

  // Exemple de contact pour tests
  static Contact sample() => Contact(
        id: '1',
        name: 'Jean Dupont',
        phone: '+33 6 12 34 56 78',
        email: 'jean.dupont@example.com',
        address: '12 rue de la Paix, 75002 Paris, France',
        imageUrl: null,
        notes: 'Contact professionnel. Préfère être appelé en matinée.',
      );
}

class ContactDetailPage extends StatelessWidget {
  final Contact contact;

  const ContactDetailPage({Key? key, required this.contact}) : super(key: key);

  void _showPlaceholderAction(BuildContext context, String action) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$action: ${contact.name}')),
    );
  }

  Widget _buildInfoTile(IconData icon, String title, String subtitle,
      {VoidCallback? onTap}) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      subtitle: Text(subtitle),
      onTap: onTap,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Détails du contact'),
        actions: [
          IconButton(
            icon: Icon(Icons.edit),
            onPressed: () => _showPlaceholderAction(context, 'Éditer'),
            tooltip: 'Éditer',
          ),
          IconButton(
            icon: Icon(Icons.delete),
            onPressed: () => _showPlaceholderAction(context, 'Supprimer'),
            tooltip: 'Supprimer',
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 24),
            CircleAvatar(
              radius: 48,
              backgroundImage:
                  contact.imageUrl != null ? NetworkImage(contact.imageUrl!) : null,
              child: contact.imageUrl == null
                  ? Text(
                      contact.name.isNotEmpty ? contact.name[0] : '?',
                      style: const TextStyle(fontSize: 40),
                    )
                  : null,
            ),
            const SizedBox(height: 12),
            Text(
              contact.name,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 12,
              children: [
                ElevatedButton.icon(
                  icon: const Icon(Icons.call),
                  label: const Text('Appeler'),
                  onPressed: () => _showPlaceholderAction(context, 'Appeler'),
                ),
                ElevatedButton.icon(
                  icon: const Icon(Icons.message),
                  label: const Text('Message'),
                  onPressed: () => _showPlaceholderAction(context, 'Message'),
                ),
                ElevatedButton.icon(
                  icon: const Icon(Icons.email),
                  label: const Text('Email'),
                  onPressed: () => _showPlaceholderAction(context, 'Email'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Card(
              margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              child: Column(
                children: [
                  _buildInfoTile(
                    Icons.phone,
                    'Téléphone',
                    contact.phone,
                    onTap: () => _showPlaceholderAction(context, 'Appeler'),
                  ),
                  const Divider(height: 1),
                  _buildInfoTile(
                    Icons.email,
                    'E‑mail',
                    contact.email,
                    onTap: () => _showPlaceholderAction(context, 'Envoyer un email'),
                  ),
                  const Divider(height: 1),
                  _buildInfoTile(
                    Icons.location_on,
                    'Adresse',
                    contact.address,
                    onTap: () => _showPlaceholderAction(context, 'Ouvrir la carte'),
                  ),
                ],
              ),
            ),
            if (contact.notes != null && contact.notes!.isNotEmpty) ...[
              const SizedBox(height: 12),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Notes',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
              ),
              const SizedBox(height: 6),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  contact.notes!,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
            ],
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

// Exemple d'utilisation :
// Navigator.of(context).push(MaterialPageRoute(
//   builder: (_) => ContactDetailPage(contact: Contact.sample()),
// ));