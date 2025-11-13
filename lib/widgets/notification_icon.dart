import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce_app/screens/notifications_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class NotificationIcon extends StatelessWidget {
  const NotificationIcon({super.key});

  @override
  Widget build(BuildContext context) {
    final User? user = FirebaseAuth.instance.currentUser;

    // If no user, show an empty box
    if (user == null) {
      return const SizedBox();
    }

    // StreamBuilder to check for unread notifications
    return StreamBuilder<QuerySnapshot>(
      // Query for unread notifications
      stream: FirebaseFirestore.instance
          .collection('notifications')
          .where('userId', isEqualTo: user.uid)
          .where('isRead', isEqualTo: false)
          .snapshots(),
      
      builder: (context, snapshot) {
        // Check if there are unread notifications
        bool hasUnread = false;
        
        if (snapshot.hasData && !snapshot.hasError) {
          hasUnread = snapshot.data!.docs.isNotEmpty;
        }

        // Badge widget
        return Badge(
          // Show a small red dot if hasUnread is true
          isLabelVisible: hasUnread,
          // The icon button itself
          child: IconButton(
            icon: const Icon(Icons.notifications_outlined),
            tooltip: 'Notifications',
            onPressed: () {
              // Navigate to the NotificationsScreen
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => const NotificationsScreen(),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
