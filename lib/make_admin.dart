import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

// Run this once to make yourself admin
Future<void> makeCurrentUserAdmin() async {
  final user = FirebaseAuth.instance.currentUser;
  
  if (user != null) {
    await FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid)
        .set({
      'email': user.email,
      'role': 'admin',
      'createdAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
    
    print('✅ User ${user.email} is now an admin!');
  } else {
    print('❌ No user is logged in');
  }
}
