import 'package:flutter/material.dart';
import 'package:smartcastle/contact_details_page.dart';

const List<String> contacts = [
  'Jensen Huang',
  'Elon Musk',
  'Warren Buffett',
  'Item 4',
  'Item 5',
  'Item 6',
  'Item 7',
  'Item 8',
];

class ContactsPage extends StatelessWidget {
  const ContactsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ListView.separated(
        itemCount: contacts.length,
        itemBuilder: (context, index) {
          // return Text(contacts[index], style: TextStyle(fontSize: 24));
          return ListTile(
            title: Text(contacts[index], style: TextStyle(fontSize: 24)),
            subtitle: Text('+7 999 999 99 99', style: TextStyle(fontSize: 16)),
            leading: CircleAvatar(
              backgroundColor: Color.fromARGB(255, 26, 71, 150),
              child: Text(
                contacts[index][0], // First letter of the contact
                style: TextStyle(color: Colors.white),
              ),
            ),
            // leading: Icon(Icons.person),
            trailing: Icon(
              Icons.phone,
              color: Color.fromARGB(255, 26, 71, 150),
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      ContactDetailsPage(contactName: contacts[index]),
                ),
              );
              // print('Tapped on ${contacts[index]}');
            },
          );
        },
        separatorBuilder: (context, index) {
          return Divider();
        },
      ),
    );
  }
}
