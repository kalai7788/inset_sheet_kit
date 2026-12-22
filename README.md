# inset_sheet_kit

Keep form fields within reach when the keyboard opens. The modal applies the keyboard inset once and lets long content scroll.

## Install from GitHub

Add to pubspec.yaml and run **flutter pub get**.

```yaml
dependencies:
  inset_sheet_kit:
    git:
      url: https://github.com/kalai7788/inset_sheet_kit.git
```

## Example

```dart
import 'package:flutter/material.dart';
import 'package:inset_sheet_kit/inset_sheet_kit.dart';

Future<String?> askCity(BuildContext context) {
  return showInsetSheet<String>(
    context: context,
    builder: (sheet) => TextField(
      autofocus: true,
      decoration: const InputDecoration(labelText: 'City'),
      onSubmitted: (city) => Navigator.pop(sheet, city),
    ),
  );
}
```

## Integration notes

Use a Column with mainAxisSize.min for multiple fields. Avoid an unbounded nested list. The default maxWidth is 600 logical pixels. Setting dismissible to false disables barrier taps and drag dismissal. Handle system back separately.

## Development

Flutter 3.19+ and Dart 3.3+. Run `flutter pub get`, `flutter analyze` and `flutter test`.

MIT · [Kalaiyarasu](https://github.com/kalai7788)
