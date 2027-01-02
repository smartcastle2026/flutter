import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool appNotificationsEnabled = false;
  bool emailNotificationsEnabled = false;
  bool darkModeEnabled = false;
  bool largeTextEnabled = false;
  bool autoBackupEnabled = false;
  bool wifiOnlyBackupEnabled = false;

  Widget sectionTitle(String title) {
    return Padding(
      padding: EdgeInsets.fromLTRB(16.0, 24.0, 16.0, 0),
      child: Text(
        title,
        style: TextStyle(
          // fontSize: 20.0,
          fontWeight: FontWeight.bold,
          color: Color.fromARGB(255, 26, 71, 150),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Settings', style: TextStyle(color: Colors.white)),
        backgroundColor: Color.fromARGB(255, 26, 71, 150),
      ),
      body: ListView(
        children: [
          sectionTitle('Notification Settings'),
          SwitchListTile(
            value: appNotificationsEnabled,
            onChanged: (value) {
              setState(() {
                appNotificationsEnabled = value;
              });
            },
            title: Text("Enable app push-notifications"),
            subtitle: Text("Receive notifications for updates"),
            secondary: Icon(
              Icons.notifications,
              color: Color.fromARGB(255, 26, 71, 150),
            ),
          ),
          Divider(),
          SwitchListTile(
            value: emailNotificationsEnabled,
            onChanged: (value) {
              setState(() {
                emailNotificationsEnabled = value;
              });
            },
            title: Text("Enable email notifications"),
            subtitle: Text("Receive notifications (max once per month)"),
            secondary: Icon(
              Icons.email,
              color: Color.fromARGB(255, 26, 71, 150),
            ),
          ),
          // Divider(),
          sectionTitle('Display Settings'),
          SwitchListTile(
            value: darkModeEnabled,
            onChanged: (value) {
              setState(() {
                darkModeEnabled = value;
              });
            },
            title: Text("Enable dark mode"),
            subtitle: Text("Use dark theme for the app"),
            secondary: Icon(
              Icons.dark_mode,
              color: Color.fromARGB(255, 26, 71, 150),
            ),
          ),
          Divider(),
          SwitchListTile(
            value: largeTextEnabled,
            onChanged: (value) {
              setState(() {
                largeTextEnabled = value;
              });
            },
            title: Text("Enable large text"),
            subtitle: Text("Use larger text for better readability"),
            secondary: Icon(
              Icons.text_fields,
              color: Color.fromARGB(255, 26, 71, 150),
            ),
          ),
          sectionTitle("Data Settings"),
          SwitchListTile(
            value: autoBackupEnabled,
            onChanged: (value) {
              setState(() {
                autoBackupEnabled = value;
              });
            },
            title: Text("Enable auto backup"),
            subtitle: Text("Automatically back up your data"),
            secondary: Icon(
              Icons.backup,
              color: Color.fromARGB(255, 26, 71, 150),
            ),
          ),
          Divider(),
          SwitchListTile(
            value: wifiOnlyBackupEnabled,
            onChanged: autoBackupEnabled
                ? (value) {
                    setState(() {
                      wifiOnlyBackupEnabled = value;
                    });
                  }
                : null,
            title: Text("Use only Wi-Fi for backup"),
            subtitle: Text("Use only Wi-Fi when backing up your data"),
            secondary: Icon(
              Icons.wifi,
              color: Color.fromARGB(255, 26, 71, 150),
            ),
          ),
        ],
      ),
    );
  }
}
