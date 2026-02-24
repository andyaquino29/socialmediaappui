import 'package:flutter/material.dart';
import 'post_model.dart';
import 'video_player_widget.dart'; // Import the new video player

class PostWidget extends StatelessWidget {
  final Post post;

  const PostWidget({super.key, required this.post});

  // A helper to build the post content (image or video)
  Widget _buildPostContent() {
    if (post.postType == PostType.video && post.postVideoUrl != null) {
      // Display the video player
      return VideoPlayerWidget(videoUrl: post.postVideoUrl!);
    }
    // Default to displaying the image
    return ClipRRect(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(0), bottom: Radius.circular(0)),
      child: Image.network(
        post.postImageUrl ?? 'https://via.placeholder.com/600x400?text=No+Image', // Fallback
        fit: BoxFit.cover,
        width: double.infinity,
        height: 250, // Fixed height for consistency
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4.0,
      margin: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 8.0),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(2.0),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Post Header (remains the same)
          Padding(
            padding: const EdgeInsets.all(2.0),
            child: Row(
              children: [
                CircleAvatar(
                  backgroundImage: NetworkImage(post.userImageUrl),
                  radius: 40,
                ),
                const SizedBox(width: 10.0),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        post.username,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      Text(
                        post.timestamp,
                        style: TextStyle(
                          color: Colors.grey[600],
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.more_horiz),
                  onPressed: () {},
                ),
              ],
            ),
          ),
          // Post Caption (remains the same)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
            child: Text(post.caption),
          ),

          // Conditionally display image or video
          _buildPostContent(),

          // Action Buttons (remains the same)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.favorite_border),
                      onPressed: () {},
                    ),
                    IconButton(
                      icon: const Icon(Icons.comment_outlined),
                      onPressed: () {},
                    ),
                    IconButton(
                      icon: const Icon(Icons.send_outlined),
                      onPressed: () {},
                    ),
                  ],
                ),
                IconButton(
                  icon: const Icon(Icons.bookmark_border),
                  onPressed: () {},
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
