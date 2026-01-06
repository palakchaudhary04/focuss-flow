class StudySession {
  final String userId;
  final DateTime startTime;
  final DateTime endTime;
  final int duration; // in minutes
  final int distractionCount;

  StudySession({
    required this.userId,
    required this.startTime,
    required this.endTime,
    required this.duration,
    required this.distractionCount,
  });

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'startTime': startTime,
      'endTime': endTime,
      'duration': duration,
      'distractionCount': distractionCount,
      'createdAt': DateTime.now(),
    };
  }
}
