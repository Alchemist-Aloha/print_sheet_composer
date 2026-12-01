import 'dart:io';

import 'package:print_sheet_composer/print_sheet_composer.dart';

Future<void> main(List<String> args) async {
  if (args.length != 2) {
    stderr.writeln('Usage: dart run example/main.dart portrait.jpg sheet.pdf');
    exitCode = 64;
    return;
  }

  final portrait = await File(args[0]).readAsBytes();
  final plan = PrintSheetSolver.solve(
    paperSize: PhysicalSize.photo4x6,
    itemSize: const PhysicalSize(35, 45),
  );
  final pdf = await PrintSheetRenderer.pdf(portrait, plan);
  final output = await File(args[1]).writeAsBytes(pdf);
  stdout.writeln(
    'Wrote ${output.path}: ${plan.copyCount} copies (35 × 45 mm).',
  );
}
