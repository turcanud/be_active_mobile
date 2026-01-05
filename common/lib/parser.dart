import 'dart:core';

extension EmptyStringExtension on String? {
  String orEmpty() {
    return this ?? '';
  }
}
