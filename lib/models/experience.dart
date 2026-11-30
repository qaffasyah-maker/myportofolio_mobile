import 'package:json_annotation/json_annotation.dart';

part 'experience.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class Experience {
  const Experience({
    required this.company,
    required this.position,
    required this.startDate,
    this.endDate,
    this.description = '',
    this.id,
  });

  factory Experience.fromJson(Map<String, dynamic> json) =>
      _$ExperienceFromJson(json);

  @JsonKey(includeToJson: false)   // id dibuat server, jangan dikirim
  final String? id;
  final String company;
  final String position;
  final String startDate;          // format "YYYY-MM-DD"
  final String? endDate;           // null = masih berlangsung
  @JsonKey(defaultValue: '')       // field opsional
  final String description;

  Map<String, dynamic> toJson() => _$ExperienceToJson(this);
}