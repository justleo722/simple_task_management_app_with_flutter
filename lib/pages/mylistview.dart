import 'package:flutter/material.dart';
import 'package:taskapp/pages/eachtask.dart';
import 'package:taskapp/pages/update_dialog.dart';
import 'package:taskapp/pages/services/firestore.dart';

final FirestoreService firestoreService = FirestoreService();

class MyListTile extends StatelessWidget {
  final String taskname;
  final String description;
  final DateTime createdAt;
  final String docID;

  const MyListTile({
    super.key,
    required this.taskname,
    required this.description,
    required this.createdAt,
    required this.docID,
  });

  void openUpdateDialog(BuildContext context, String docID) {
    showDialog(
      context: context,
      builder: (context) {
        return UpdateDialog(
          docID: docID,
          initialTask: taskname,
          initialDesc: description,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => EachTask(
              title: taskname,
              description: description,
              createdAt: createdAt,
            ),
          ),
        );
      },
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Container(
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 185, 212, 255),
            borderRadius: BorderRadius.circular(50),
          ),
          child: ListTile(
            title: Text(
              taskname,
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: const Icon(Icons.edit),
                  onPressed: () {
                    openUpdateDialog(context, docID);
                  },
                ),
                IconButton(
                  icon: const Icon(
                    Icons.delete,
                    color: Colors.red,
                  ),
                  onPressed: () {
                    // Show confirmation dialog
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: const Text('Delete Task'),
                        content: const Text('Are you sure you want to delete this task?'),
                        actions: [
                          TextButton(
                            onPressed: () {
                              Navigator.pop(context); // Close dialog
                            },
                            child: const Text('Cancel'),
                          ),
                          TextButton(
                            onPressed: () async {
                              await firestoreService.deleteTask(docID);
                              Navigator.pop(context); // Close dialog
                            },
                            style: TextButton.styleFrom(
                              foregroundColor: Colors.red,
                            ),
                            child: const Text('Delete'),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
