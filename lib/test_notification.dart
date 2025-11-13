import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

// Test function to create a sample notification for the current user
Future<void> createTestNotification() async {
  final User? user = FirebaseAuth.instance.currentUser;
  
  if (user == null) {
    print('❌ No user logged in. Please login first.');
    return;
  }

  try {
    await FirebaseFirestore.instance.collection('notifications').add({
      'userId': user.uid,
      'title': '🎉 Welcome to Tejano PC Components!',
      'body': 'Thanks for joining our Laptop & PC Components store. Enjoy 10% off your first purchase!',
      'orderId': 'WELCOME-${DateTime.now().millisecondsSinceEpoch}',
      'createdAt': FieldValue.serverTimestamp(),
      'isRead': false,
    });
    
    print('✅ Test notification created successfully for user: ${user.email}');
  } catch (e) {
    print('❌ Error creating test notification: $e');
  }
}
