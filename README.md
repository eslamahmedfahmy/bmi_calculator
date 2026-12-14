# bmi_calculator

A small Flutter BMI calculator. Pick male or female, set your height with the slider, adjust weight
and age with the steppers, then press Calculator. The result screen shows the BMI value and the
category in English and Arabic, using the adult thresholds for each sex.

| Form | Result |
|---|---|
| <img src="docs/screenshots/form.png" width="240"> | <img src="docs/screenshots/result.png" width="240"> |

Both screenshots are from the web build of this branch (`flutter build web --release`, served
locally, headless Chrome at 390x844): the form as it opens, and the result after choosing Male,
weight 63 kg and age 20, which the app computes as 44, Obese class III.

## Run

```bash
flutter pub get
flutter run            # or: flutter run -d chrome
```

No keys, no backend, no permissions. The whole app is local state.

## How the result is worked out

`BmiResult` takes the height in centimetres, the weight in kilograms and the age, computes the BMI
and maps it to a category. The thresholds differ by sex and age (20+ for male, 18+ for female), which
is what the original code did and what the tests pin down. The categories are shown in both English
and Arabic.

## Verification

Checked on this branch:

- `flutter analyze`: no issues. Six were fixed in code: the `material_ui` import migration, a named
  `key` parameter on `MyApp`, and `BmiResult.category` made final by moving the category logic into a
  static function instead of assigning a field from the constructor body. A pre-existing
  `// ignore_for_file` in `bmi_result_screen.dart` was removed because nothing needed it any more.
- `flutter test`: one widget test passes. It replaces the default counter test that shipped with the
  project (it tapped a counter this app does not have, so it could never pass) and checks that the
  form opens with its title, height, weight, age and the Calculator button.
- `flutter build web --release` succeeds, which is where the screenshots above come from.
- `.github/workflows/flutter.yml` runs pub get, analyze, the tests and a debug APK build; the first
  push is its first real run.

Not checked: the Android APK beyond what CI will run, and the iOS build.
