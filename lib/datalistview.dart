import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class DataListView extends StatelessWidget {
  const DataListView({super.key});

  Future<void> deleteData(String id) async {
    await FirebaseFirestore.instance
        .collection("students")
        .doc(id)
        .delete();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection("students")
          .snapshots(),
      builder: (context, snapshot) {

        if (!snapshot.hasData) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        return ListView.builder(
          itemCount: snapshot.data!.docs.length,
          itemBuilder: (context, index) {

            var data = snapshot.data!.docs[index];

            return Card(
              child: ListTile(
                title: Text(data['name']),
                subtitle: Text(data['email']),
                trailing: IconButton(
                  icon: const Icon(
                    Icons.delete,
                    color: Colors.red,
                  ),
                  onPressed: () {
                    deleteData(data.id);
                  },
                ),
              ),
            );
          },
        );
      },
    );
  }
}