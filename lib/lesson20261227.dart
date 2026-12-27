import 'package:flutter/material.dart';

class Lesson20261227 extends StatefulWidget {
  const Lesson20261227({super.key});

  @override
  State<Lesson20261227> createState() => _Lesson20261227State();
}

class _Lesson20261227State extends State<Lesson20261227> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  // String group = "Friends";
  String? group;
  static const groups = ["Friends", "Family", "Work", "Study", "Others"];

  @override
  void dispose() {
    // TODO: implement dispose
    nameController.dispose();
    emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Lesson 2026-12-27', style: TextStyle(color: Colors.white)),
        backgroundColor: Color.fromARGB(255, 26, 71, 150),
      ),
      body: Form(
        key: formKey,
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              TextFormField(
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    // if (value!.isEmpty) {
                    return "You MUST enter your username";
                  }
                  return null;
                },
                controller: nameController,
                decoration: InputDecoration(
                  labelText: 'Type your username:',
                  prefixIcon: Icon(Icons.person),
                  hintText: 'Erik Smith',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16.0),
                  ),
                ),
              ),
              SizedBox(height: 16.0),
              TextFormField(
                validator: (value) {
                  final v = value ?? "";

                  if (v.isEmpty) {
                    // if (value!.isEmpty) {
                    return "You MUST enter your email";
                  }
                  if (!v.contains("@")) {
                    return "Check your email! It should have '@' symbol";
                  }
                  if (!v.contains(".")) {
                    return "Check your email! It should have '.' symbol";
                  }
                  if (v.contains(" ")) {
                    return "Check your email! It should NOT have space!";
                  }
                  return null;
                },
                controller: emailController,
                decoration: InputDecoration(
                  labelText: 'Type your email:',
                  prefixIcon: Icon(Icons.email),
                  hintText: 'google@withgoogle.com',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16.0),
                  ),
                ),
              ),
              SizedBox(height: 16.0),
              DropdownButton(
                value: group,
                hint: Text("Contact Group"),
                items: groups.map((g) {
                  return DropdownMenuItem(value: g, child: Text(g));
                }).toList(),
                // [
                //   DropdownMenuItem(value: "Family", child: Text("Family")),
                //   DropdownMenuItem(value: "Friends", child: Text("Friends")),
                //   DropdownMenuItem(value: "Work", child: Text("Work")),
                //   DropdownMenuItem(value: "Study", child: Text("Study")),
                // ],
                onChanged: (value) {
                  setState(() {
                    group = value;
                  });
                },
              ),
              SizedBox(height: 16.0),
              ElevatedButton(
                // onPressed: () => print(nameController.text),
                // onPressed: () => nameController.clear(),
                onPressed: () {
                  if (formKey.currentState!.validate()) {
                    print("All right!");
                  }
                },
                child: Text('Save'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
