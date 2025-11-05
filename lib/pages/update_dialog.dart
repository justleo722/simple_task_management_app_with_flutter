import 'package:flutter/material.dart';
import 'package:taskapp/pages/services/firestore.dart';

final FirestoreService firestoreService = FirestoreService();

class UpdateDialog extends StatefulWidget {
  final String docID;
  final String initialTask;
  final String initialDesc;

  const UpdateDialog({
    super.key,
    required this.docID,
    required this.initialTask,
    required this.initialDesc,
  });

  @override
  State<UpdateDialog> createState() => _UpdateDialogState();
}

class _UpdateDialogState extends State<UpdateDialog> {
  late TextEditingController myController3;
  late TextEditingController myController4;

  @override
  void initState() {
    super.initState();
    myController3 = TextEditingController(text: widget.initialTask);
    myController4 = TextEditingController(text: widget.initialDesc);
  }

  @override
  void dispose() {
    myController3.dispose();
    myController4.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text("Update Task"),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // task name text field
            TextField(
              controller: myController3,
              maxLines: 1,
              decoration: InputDecoration(
                hintText: "Enter Task Name...",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
            const SizedBox(height: 10),
            // description textfield
            TextField(
              controller: myController4,
              minLines: 3,
              maxLines: 3,
              decoration: InputDecoration(
                hintText: "Enter Description of the task...",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
            const SizedBox(height: 10),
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
                  onPressed: () async {
                    // call updateTask with docID and new values
                    await firestoreService.updateTask(
                      widget.docID,
                      myController3.text,
                      myController4.text,
                    );
                    myController3.clear();
                    myController4.clear();
                    Navigator.pop(context);
                  },

                  child: const Text(
                    "Update",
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
