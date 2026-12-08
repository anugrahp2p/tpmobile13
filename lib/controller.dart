import 'package:cloud_firestore/cloud_firestore.dart';

class Controller {
  final CollectionReference users = FirebaseFirestore.instance.collection(
    'users',
  );

  // create
  Future<void> createUsers(String name, String description) {
    return users.add({'name': name, 'description': description});
  }

  // read
  Stream<QuerySnapshot> StreamUsers() {
    return users.snapshots();
  }
}
