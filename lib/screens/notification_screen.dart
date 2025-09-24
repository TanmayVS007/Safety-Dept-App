import 'package:flutter/material.dart';
import 'package:safety_dept_app/common/app_bar.dart';

class NotificationScreen extends StatelessWidget {
  static const String routeName = '/notifications';
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(
        title: 'Notifications',
        showBackButton: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: 10,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: Colors.blue,
                child: Icon(Icons.notifications, color: Colors.white),
              ),
              title: Text('Notification ${index + 1}'),
              subtitle: Text('This is notification message ${index + 1}'),
              trailing: Text('${index + 1}h ago'),
            ),
          );
        },
      ),
    );
  }
}
