import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/safety_report.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final String _collection = 'safety_reports';

  // Add a new safety report
  Future<String> addReport(SafetyReport report) async {
    try {
      DocumentReference docRef = await _db.collection(_collection).add(report.toMap());
      return docRef.id;
    } catch (e) {
      throw Exception('Error adding report: $e');
    }
  }

  // Get all reports (stream)
  Stream<List<SafetyReport>> getReports() {
    return _db
        .collection(_collection)
        .orderBy('timestamp', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => SafetyReport.fromFirestore(doc))
            .toList());
  }

  // Get reports by user
  Stream<List<SafetyReport>> getUserReports(String userId) {
    return _db
        .collection(_collection)
        .where('reporterId', isEqualTo: userId)
        .orderBy('timestamp', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => SafetyReport.fromFirestore(doc))
            .toList());
  }

  // Get reports by category
  Stream<List<SafetyReport>> getReportsByCategory(String category) {
    return _db
        .collection(_collection)
        .where('category', isEqualTo: category)
        .orderBy('timestamp', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => SafetyReport.fromFirestore(doc))
            .toList());
  }

  // Update report status
  Future<void> updateReportStatus(String reportId, String status) async {
    try {
      await _db.collection(_collection).doc(reportId).update({
        'status': status,
      });
    } catch (e) {
      throw Exception('Error updating report status: $e');
    }
  }

  // Delete report
  Future<void> deleteReport(String reportId) async {
    try {
      await _db.collection(_collection).doc(reportId).delete();
    } catch (e) {
      throw Exception('Error deleting report: $e');
    }
  }

  // Get single report
  Future<SafetyReport?> getReport(String reportId) async {
    try {
      DocumentSnapshot doc = await _db.collection(_collection).doc(reportId).get();
      if (doc.exists) {
        return SafetyReport.fromFirestore(doc);
      }
      return null;
    } catch (e) {
      throw Exception('Error getting report: $e');
    }
  }
}