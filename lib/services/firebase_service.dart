import 'package:firebase_database/firebase_database.dart';
import 'package:catatankuliah/models/catatan_model.dart';
import 'package:catatankuliah/models/mata_kuliah_model.dart';

class FirebaseService {
  final DatabaseReference _db = FirebaseDatabase.instance.ref();

  Stream<List<MataKuliahModel>> getCourses() {
    return _db.child('courses').onValue.map((event) {
      if (event.snapshot.value == null) return [];
      final data = event.snapshot.value as Map<dynamic, dynamic>;
      return data.entries
          .map(
            (e) => MataKuliahModel.fromMap(
              e.key.toString(),
              e.value as Map<dynamic, dynamic>,
            ),
          )
          .toList();
    });
  }

  Future<void> addCourse(MataKuliahModel course) async {
    await _db.child('courses').push().set(course.toMap());
  }

  Future<void> deleteCourse(String id) async {
    await _db.child('courses').child(id).remove();
  }

  Stream<List<CatatanModel>> getNotes() {
    return _db.child('notes').onValue.map((event) {
      if (event.snapshot.value == null) return [];
      final data = event.snapshot.value as Map<dynamic, dynamic>;
      final list = data.entries
          .map(
            (e) => CatatanModel.fromMap(
              e.key.toString(),
              e.value as Map<dynamic, dynamic>,
            ),
          )
          .toList();
      list.sort((a, b) => b.waktuDibuat.compareTo(a.waktuDibuat));
      return list;
    });
  }

  Future<void> addNote(CatatanModel note) async {
    await _db.child('notes').push().set(note.toMap());
  }

  Future<void> updateNote(CatatanModel note) async {
    await _db.child('notes').child(note.id).update(note.toMap());
  }

  Future<void> deleteNote(String id) async {
    await _db.child('notes').child(id).remove();
  }
}
