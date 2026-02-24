import 'package:flutter/material.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Sample notification data
    final List<String> notifications = [
      'Jhane Fernandez liked your post.',
      'Jasper Batilo commented: "Great shot!"',
      'You have a new follower: ArtLover',
      'Jairo Benjamin Manal mentioned you in a post.',
      'Your video is getting a lot of views!',
    ];

    return ListView.builder(
      itemCount: notifications.length,
      itemBuilder: (context, index) {
        return ListTile(
          leading: const Icon(Icons.person),
          title: Text(notifications[index]),
          subtitle: Text('${(index + 1) * 5} minutes ago'),
          onTap: () {},
        );
      },
    );
  }
}
