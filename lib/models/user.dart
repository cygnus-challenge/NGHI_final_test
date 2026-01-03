import 'package:equatable/equatable.dart';

class User extends Equatable {
  const User({
    required this.displayName,
    required this.reputation,
    required this.profileImage,
    required this.location,
    required this.creationDate,
  });

  final String displayName;
  final int reputation;
  final String profileImage;
  final String location;
  final int creationDate;


  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      displayName: json['display_name'] ?? 'No Name',
      reputation: json['reputation'] ?? 0,
      profileImage: json['profile_image'] ?? '',
      location: json['location'] ?? 'Unknown',
      creationDate: json['creation_date'] ?? 0,
    );
  }

  String get formattedDate {
    // Dart use milliseconds, API sent seconds
    final date = DateTime.fromMillisecondsSinceEpoch(creationDate * 1000);
    return "${date.day}/${date.month}/${date.year}";
  }

  @override
  List<Object?> get props => [displayName, reputation, profileImage, location];
}