# Print sheet composer

Pure Dart N-up packing and print output. Use `PhysicalSize` to keep paper and photo geometry in millimeters. The solver returns centered placements and optional trim segments, in top-left coordinates. Safe margins and gutters reduce capacity; select zero for tight borderless photo paper. The plan reports zero copies if the photo does not fit.

## Install

```sh
dart pub add print_sheet_composer
```

## Render a sheet

```dart
import 'package:print_sheet_composer/print_sheet_composer.dart';

final plan = PrintSheetSolver.solve(
  paperSize: PhysicalSize.photo4x6,
  itemSize: const PhysicalSize(35, 45),
);
final pdf = await PrintSheetRenderer.pdf(encodedPortrait, plan);
```

Pass encoded portrait bytes to `PrintSheetRenderer.png` or `.jpeg` to include the requested DPI as image metadata. Print the PDF at 100% to preserve its physical dimensions.

## Try the example

From the package root, pass an already-cropped portrait and an output path:

```sh
dart run example/main.dart portrait.jpg sheet.pdf
```

Run `dart test` to check packing, trim marks, and output dimensions. No Flutter
SDK is required.
