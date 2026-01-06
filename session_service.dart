import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/study_session.dart';

class SessionService {
  final _db = FirebaseFirestore.instance;

  Future<void> saveSession(StudySession session) async {
    await _db.collection('sessions').add(session.toMap());
  }
}
