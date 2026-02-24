import 'package:flutter/material.dart';
import 'post_model.dart';
import 'post_widget.dart';

class FeedScreen extends StatelessWidget {
  final List<Post> posts;

  const FeedScreen({super.key, required this.posts});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      // Padding to prevent the bottom nav bar from covering content
      padding: const EdgeInsets.only(top: 8.0, bottom: 80.0),
      itemCount: posts.length,
      itemBuilder: (BuildContext context, int index) {
        return PostWidget(post: posts[index]);
      },
    );
  }
}
