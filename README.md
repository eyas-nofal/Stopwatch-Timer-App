# Flutter Stopwatch App

A Flutter stopwatch app that tracks elapsed time in hours, minutes, and seconds with start, pause, resume, and reset controls.

**Flutter · Dart**

---

## Features

- Counts elapsed time upward every second across padded **Hours**, **Minutes**, and **Seconds** cards.
- Transitions cleanly from **START** to paired **STOP / RESUME** and **RESET** controls once running.
- Color-coded state feedback for active, paused, and reset actions.

## Implementation Detail

Uses `Timer.periodic(const Duration(seconds: 1), ...)` in `lib/main.dart` to increment a `Duration` state and explicitly cancels active timers on stop, reset, and inside `State.dispose()` to avoid leaking timers when the widget is unmounted.

> **Scope note:** Implements count-up stopwatch behavior only (no separate countdown timer mode).

---

## Prerequisites & Setup

### Prerequisites
- **Flutter SDK** and **Dart SDK** `^3.9.2`

### Run Locally
```bash
git clone https://github.com/eyas-nofal/Stopwatch-Timer-App.git
cd Stopwatch-Timer-App
flutter pub get
flutter run
```
