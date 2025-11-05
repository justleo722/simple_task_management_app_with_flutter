import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:taskapp/pages/dialogbox.dart';
import 'package:taskapp/pages/mylistview.dart';
import 'package:taskapp/pages/services/firestore.dart';

final FirestoreService firestoreService = FirestoreService();

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  // method to open dialog
  void openDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return MyDialog();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],

      // App Bar
      appBar: AppBar(
        backgroundColor: Colors.blueAccent[100],
        centerTitle: true,
        title: Text(
          "Manager Your Tasks",
          style: GoogleFonts.ubuntuSans(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),   

      //floating action button
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          openDialog(context);
        },
        //backgroundColor: Colors.blueAccent[100],
        foregroundColor: Colors.black,
        shape: CircleBorder(),
        child: Image.asset("lib/icons/plus.png"),
      ),

      body: StreamBuilder<QuerySnapshot>(
        stream: firestoreService.getTasksStream(),
        builder: (context, AsyncSnapshot<QuerySnapshot> snapshot) {
          //if the snapshot had data
          if (snapshot.hasData) {
            List tasksList = snapshot.data!.docs;

            return ListView.builder(
              itemCount: tasksList.length,
              itemBuilder: (context, index) {
                //get each doc individually
                DocumentSnapshot document = tasksList[index];
                String docID = document.id;

                //get task from each doc
                Map<String, dynamic> data =
                    document.data() as Map<String, dynamic>;
                String taskText = data['task'];
                String description = data['desc'] ?? 'No description';
                DateTime createdAt = (data['timestamp'] as Timestamp).toDate();

                //display as a list tile
                return MyListTile(
                  taskname: taskText,
                  description: description,
                  createdAt: createdAt,
                  docID: docID,
                );
              },
            );
          } else {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }
        },
      ),
    );
  }
}
