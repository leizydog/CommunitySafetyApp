import 'package:cloud_firestore/cloud_firestore.dart';

class SafetyReport {
  final String? id;
  final String title;
  final String description;
  final String category;
  final String location;
  final String reporterId;
  final String reporterEmail;
  final DateTime timestamp;
  final String status;
  final double? latitude;
  final double? longitude;

  SafetyReport({
    this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.location,
    required this.reporterId,
    required this.reporterEmail,
    required this.timestamp,
    this.status = 'pending',
    this.latitude,
    this.longitude,
  });

  // Convert to Map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'category': category,
      'location': location,
      'reporterId': reporterId,
      'reporterEmail': reporterEmail,
      'timestamp': Timestamp.fromDate(timestamp),
      'status': status,
      'latitude': latitude,
      'longitude': longitude,
    };
  }

  // Create from Firestore document
  factory SafetyReport.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    
    return SafetyReport(
      id: doc.id,
      title: data['title'] ?? '',
      description: data['description'] ?? '',
      category: data['category'] ?? '',
      location: data['location'] ?? '',
      reporterId: data['reporterId'] ?? '',
      reporterEmail: data['reporterEmail'] ?? '',
      timestamp: (data['timestamp'] as Timestamp).toDate(),
      status: data['status'] ?? 'pending',
      latitude: data['latitude']?.toDouble(),
      longitude: data['longitude']?.toDouble(),
    );
  }

  // Copy with method for updates
  SafetyReport copyWith({
    String? id,
    String? title,
    String? description,
    String? category,
    String? location,
    String? reporterId,
    String? reporterEmail,
    DateTime? timestamp,
    String? status,
    double? latitude,
    double? longitude,
  }) {
    return SafetyReport(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      location: location ?? this.location,
      reporterId: reporterId ?? this.reporterId,
      reporterEmail: reporterEmail ?? this.reporterEmail,
      timestamp: timestamp ?? this.timestamp,
      status: status ?? this.status,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
    );
  }
}