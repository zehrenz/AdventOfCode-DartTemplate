import 'dart:io' show Platform, File;
import 'package:path/path.dart' as Path show Context, dirname, Style;

class RunUtils {
  static String timingString(Duration dur) {
    if (dur.inSeconds != 0)
      return '${dur.inSeconds}.${dur.inMilliseconds.toString().padLeft(3, '0')}s';
    else if (dur.inMilliseconds > 10)
      return '${dur.inMilliseconds}ms';
    else if (dur.inMilliseconds != 0)
      return '${dur.inMilliseconds}.${dur.inMicroseconds.toString().padLeft(3, '0')}ms';
    else
      return '${dur.inMicroseconds}µs';
  }

  static void runWithTiming<T>(
    T parser(String rawInput),
    String part1Solver(T input)?,
    String part2Solver(T input)?,
    String rawInput,
  ) {
    Stopwatch stopwatch = new Stopwatch()..start();
    var inputP1 = parser(rawInput);
    var timeParse = stopwatch.elapsed;
    // Parse again for part 2 to allow any mutations,
    // but don't count that time
    stopwatch.stop();
    var inputP2 = parser(rawInput);

    String solutionP1 = "", solutionP2 = "";
    stopwatch.start();
    if (part1Solver != null) solutionP1 = part1Solver(inputP1);
    var timeP1 = stopwatch.elapsed;
    if (part2Solver != null) solutionP2 = part2Solver(inputP2);
    var timeP2 = stopwatch.elapsed;
    stopwatch.stop();

    print('Parse time: ${timingString(timeParse)}');
    if (part1Solver != null && solutionP1.isNotEmpty)
      print('Part 1 (${timingString(timeP1 - timeParse)}): ${solutionP1}');
    if (part2Solver != null && solutionP2.isNotEmpty)
      print('Part 2 (${timingString(timeP2 - timeP1)}): ${solutionP2}');
    print('Ran in ${timingString(timeP2)}');
  }

  static String to_abs_path(path, [base_dir = null]) {
    Path.Context context;
    if (Platform.isWindows) {
      context = new Path.Context(style: Path.Style.windows);
    } else {
      context = new Path.Context(style: Path.Style.posix);
    }
    base_dir ??=
        // Helps with running compiled scripts
        Platform.environment['AOC_BASE_DIR'] ??
        Path.dirname(Platform.script.toFilePath());
    path = context.join(base_dir, path);
    return context.normalize(path);
  }

  static String readToString(path, [base_dir = null]) {
    var contents = File(to_abs_path(path, base_dir)).readAsStringSync();
    // Normalize line endings to Unix style
    contents = contents.replaceAll('\r\n', '\n');
    if (contents.isNotEmpty) {
      // Remove trailing newline if present
      if (contents.endsWith('\n')) {
        contents = contents.substring(0, contents.length - 1);
      }
    }
    return contents;
  }
}
