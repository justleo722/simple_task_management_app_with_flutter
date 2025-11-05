import 'package:flutter/material.dart';
import 'package:taskapp/pages/services/firestore.dart';

final FirestoreService firestoreService = FirestoreService();

class MyDialog extends StatelessWidget {
  MyDialog({super.key});

  final TextEditingController myController1 = TextEditingController();
  final TextEditingController myController2 = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text("Add New Task"),
      content: Container(
        height: 212,
        child: Column(
          children: [
            // task name text field
            TextField(
              controller: myController1,
              maxLines: 1,
              decoration: InputDecoration(
                hintText: "Enter Task Name...",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
            SizedBox(height: 10),
            // description textfield
            TextField(
              controller: myController2,
              minLines: 3,
              maxLines: 3,
              decoration: InputDecoration(
                hintText: "Enter Description of the task...",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
            SizedBox(height: 10),
            // action buttons to save data into database
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                ElevatedButton(
                  style: ButtonStyle(
                    backgroundColor: WidgetStateProperty.all(
                      Colors.blueAccent[100],
                    ),
                  ),
                  onPressed: () {
                    firestoreService.addTask(
                      myController1.text,
                      myController2.text,
                    );
                    myController1.clear();
                    myController2.clear();
                    Navigator.pop(context);
                  },

                  child: Text(
                    "Save",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
