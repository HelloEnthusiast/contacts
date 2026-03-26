import 'package:flutter/material.dart';

class ContactsPage extends StatelessWidget {
  const ContactsPage({super.key});

  final List<Map<String, String>> contacts = const [
    {'name': 'Ram', 'phone': '9811111111'},
    {'name': 'Sita', 'phone': '9822222222'},
    {'name': 'Hari', 'phone': '9833333333'},
    {'name': 'Gita', 'phone': '9844444444'},
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: contacts.length,
      itemBuilder: (context, index) {
        return ListTile(
          leading: const CircleAvatar(
            child: Icon(Icons.person),
          ),
          title: Text(contacts[index]['name']!),
          subtitle: Text(contacts[index]['phone']!),
          trailing: IconButton(
            icon: const Icon(Icons.call),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Calling ${contacts[index]['name']}'),
                ),
              );
            },
          ),
        );
      },
    );
  }
}