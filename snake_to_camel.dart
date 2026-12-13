import 'dart:io';
import 'dart:async';

String toCamelCase(String name) {
  if (name == '_' || name.isEmpty) return name;

  var parts = name.toLowerCase().split('_').where((p) => p.isNotEmpty).toList();
  if (parts.isEmpty) return name;

  return parts[0] +
      parts
          .sublist(1)
          .map((word) {
            if (word.isEmpty) return '';
            if (RegExp(r'^\d+$').hasMatch(word)) return word;
            return word[0].toUpperCase() + word.substring(1);
          })
          .join('');
}

List<(String, bool)> splitCode(String src) => (_Splitter(src)..code()).finish();

class _Splitter {
  final String s;
  int i = 0;
  int start = 0;
  final parts = <(String, bool)>[];

  _Splitter(this.s);

  List<(String, bool)> finish() {
    flush(true);
    return parts;
  }

  void flush(bool isCode) {
    if (i > s.length) i = s.length;
    if (i > start) parts.add((s.substring(start, i), isCode));
    start = i;
  }

  bool isIdent(String c) => RegExp(r'[A-Za-z0-9_$]').hasMatch(c);

  void code({bool interpolation = false}) {
    var depth = 0;
    while (i < s.length) {
      final c = s[i];
      if (s.startsWith('//', i)) {
        flush(true);
        while (i < s.length && s[i] != '\n') i++;
        flush(false);
      } else if (s.startsWith('/*', i)) {
        flush(true);
        blockComment();
      } else if (c == '"' || c == "'") {
        flush(true);
        string(raw: false);
      } else if (c == 'r' &&
          i + 1 < s.length &&
          (s[i + 1] == '"' || s[i + 1] == "'") &&
          (i == 0 || !isIdent(s[i - 1]))) {
        flush(true);
        i++;
        string(raw: true);
      } else if (c == '{') {
        depth++;
        i++;
      } else if (c == '}') {
        if (interpolation && depth == 0) return;
        depth--;
        i++;
      } else {
        i++;
      }
    }
  }

  void blockComment() {
    var depth = 0;
    while (i < s.length) {
      if (s.startsWith('/*', i)) {
        depth++;
        i += 2;
      } else if (s.startsWith('*/', i)) {
        depth--;
        i += 2;
        if (depth == 0) break;
      } else {
        i++;
      }
    }
    flush(false);
  }

  void string({required bool raw}) {
    final q = s[i];
    final close = s.startsWith(q * 3, i) ? q * 3 : q;
    i += close.length;
    while (i < s.length) {
      if (s.startsWith(close, i)) {
        i += close.length;
        break;
      }
      final c = s[i];
      if (!raw && c == r'\') {
        i += 2;
      } else if (!raw && s.startsWith(r'${', i)) {
        i += 2;
        flush(false);
        code(interpolation: true);
        flush(true);
        i++;
      } else if (!raw && c == r'$') {
        i++;
        flush(false);
        while (i < s.length && RegExp(r'[A-Za-z0-9_]').hasMatch(s[i])) i++;
        flush(true);
      } else if (close.length == 1 && c == '\n') {
        break;
      } else {
        i++;
      }
    }
    flush(false);
  }
}

Future<void> processFiles(
  Directory directory,
  Map<String, String> replacements,
) async {
  await for (final entity in directory.list(recursive: true)) {
    if (entity is File && entity.path.endsWith('.dart')) {
      try {
        final original = await entity.readAsString();
        final buffer = StringBuffer();

        for (final (text, isCode) in splitCode(original)) {
          var part = text;
          if (isCode) {
            replacements.forEach((oldName, newName) {
              final pattern = RegExp(r'\b' + RegExp.escape(oldName) + r'\b');
              part = part.replaceAll(pattern, newName);
            });
          }
          buffer.write(part);
        }

        final content = buffer.toString();
        if (content != original) {
          await entity.writeAsString(content);
          print('Change file : ${entity.path}');
        }
      } catch (e) {
        print('Error ${entity.path}: $e');
      }
    }
  }
}

void main() async {
  const projectDir = 'lib';
  final pattern = RegExp(
    r'\b(?:const|final)\s+(?:[A-Za-z_<>]+\s+)?([A-Z_][A-Z0-9_]*)\s*=\s*[^;]+;',
    multiLine: true,
  );
  final replacements = <String, String>{};
  final directory = Directory(projectDir);

  print('Finding ....\n');

  try {
    await for (final entity in directory.list(recursive: true)) {
      if (entity is File && entity.path.endsWith('.dart')) {
        try {
          final content = splitCode(await entity.readAsString())
              .map((p) => p.$2 ? p.$1 : p.$1.replaceAll(RegExp(r'[^\n]'), ' '))
              .join();
          final matches = pattern.allMatches(content);

          for (final match in matches) {
            final varName = match.group(1)!;
            if (varName != '_' &&
                !varName.startsWith('_') &&
                !replacements.containsKey(varName)) {
              replacements[varName] = toCamelCase(varName);
            }
          }
          final enumMatches = RegExp(r'enum\s+\w+\s*\{([^}]*)\}')
              .allMatches(content);
          for (final match in enumMatches) {
            final values = match.group(1)!;
            values.split(',').forEach((value) {
              final trimmedValue = value.trim();
              if (trimmedValue.isNotEmpty &&
                  !replacements.containsKey(trimmedValue)) {
                replacements[trimmedValue] = toCamelCase(trimmedValue);
              }
            });
          }
        } catch (e) {
          print('Error ${entity.path}: $e');
        }
      }
    }

    print('Will Change this: ');
    replacements.forEach((k, v) => print('$k → $v'));

    print('Apply ? (y/n)');
    final input = stdin.readLineSync();

    if (input?.toLowerCase() != 'y') {
      print('Cancel');
      return;
    }

    print('is Working now ...');

    await processFiles(directory, replacements);

    print('Done ${replacements.length}');
  } catch (e) {
    print('Error $e');
  }
}
