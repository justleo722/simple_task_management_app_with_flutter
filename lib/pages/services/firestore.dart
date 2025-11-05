import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  // get collection of instances
  final CollectionReference tasks = FirebaseFirestore.instance.collection(
    'tasks',
  );

  // store data in database
  Future<void> addTask(String task, String desc) {
    return tasks.add({
      'task': task,
      'desc': desc,
      'timestamp': Timestamp.now(),
    });
  }

  // READ data from firestore database
  Stream<QuerySnapshot> getTasksStream() {
    final tasksStream = tasks
        .orderBy('timestamp', descending: true)
        .snapshots();

    return tasksStream;
  }

  // UPDATE the fields
  Future<void> updateTask(String docID, String newTask, String newDesc) {
    return tasks.doc(docID).update({
      'task':newTask,
      'desc':newDesc,
      'timestamp':Timestamp.now(),
    });
  }

  // DELETE a task
  Future<void> deleteTask(String docID) {
    return tasks.doc(docID).delete();
  }
}
