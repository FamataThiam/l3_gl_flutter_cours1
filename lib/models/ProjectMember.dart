class ProjectMember {
  final String id;
  final String projectId;
  final String userId;
  final String role;
  final DateTime venue;

  ProjectMember({
    required this.id,
    required this.projectId,
    required this.userId,
    required this.role,
    DateTime? venue,
  }) : venue = venue ?? DateTime.now();

  ProjectMember copyWith({
    String? id,
    String? projectId,
    String? userId,
    String? role,
    DateTime? venue,
  }) {
    return ProjectMember(
      id: id ?? this.id,
      projectId: projectId ?? this.projectId,
      userId: userId ?? this.userId,
      role: role ?? this.role,
      venue: venue ?? this.venue,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'projectId': projectId,
      'userId': userId,
      'role': role,
      'venue': venue.toIso8601String(),
    };
  }

  factory ProjectMember.fromMap(Map<String, dynamic> map) {
    return ProjectMember(
      id: map['id'],
      projectId: map['projectId'],
      userId: map['userId'],
      role: map['role'],
      venue: DateTime.parse(map['venue']),
    );
  }
}
