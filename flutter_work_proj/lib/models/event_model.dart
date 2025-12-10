import 'package:flutter/material.dart';

class Event {
  final String id;
  final String title;
  final String category;
  final DateTime dateTime;
  final Color color;
  final String location;

  Event({
    required this.id,
    required this.title,
    required this.category,
    required this.dateTime,
    required this.color,
    required this.location,
  });
}
