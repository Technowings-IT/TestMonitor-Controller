# TestMonitor Controller

A Flutter application for controlling TestMonitor devices, enabling centralized management of multiple testers through a single, intuitive interface.

## Features

- **Test Control**: Start and stop tests on connected TestMonitor devices.
- **Channel Selection**: Manually select and set channel numbers for precise control.
- **Charge Hold**: Activate or deactivate charge hold mode to manage device charging states.
- **KVE Mode**: Access and interact with KVE (Key-Value Editor) data for advanced configuration and monitoring.
- **Real-time Status**: View live system status, including test state, selected channel, charge hold status, and latest readings.
- **Secure Login**: Authenticated access with username and password protection.
- **Cross-Platform**: Supports Android and iOS devices.
- **Custom Branding**: Includes custom app logo and professional UI design.

This app allows you to control different testers seamlessly, providing all essential functions (start/stop, channel selection, charge hold, and KVE) within a single application.

## Getting Started

These instructions will get you a copy of the project up and running on your local machine for development and testing purposes.

### Prerequisites

- Flutter SDK installed. Follow the official guide: [Flutter installation](https://docs.flutter.dev/get-started/install)
- An IDE such as VS Code or Android Studio with Flutter plugins.
- Android or iOS device/emulator for testing.
- TestMonitor device connected to the same network for full functionality.

### Installation

1. Clone the repository:
   ```
   git clone <repository-url>
   ```
2. Navigate to the project directory:
   ```
   cd start_stop_TestMoniter
   ```
3. Install dependencies:
   ```
   flutter pub get
   ```

### Running the App

Run the app on an emulator or connected device:
```
flutter run
```

### Custom App Logo

This project uses a custom app logo located at `assets/app_logo.png`. The app icons for Android and iOS are generated using the `flutter_launcher_icons` package.

To regenerate app icons after updating the logo:

1. Ensure `flutter_launcher_icons` is added in `pubspec.yaml` under `dev_dependencies`.
2. Run:
   ```
   flutter pub get
   flutter pub run flutter_launcher_icons:main
   ```

### Usage

1. Launch the app and log in with the default credentials (TWAIPL / 1234).
2. Connect to your TestMonitor device via WiFi.
3. Use the dashboard to:
   - Start or stop tests
   - Select channels (blocked when test is running or charge hold is active)
   - Toggle charge hold
   - Access KVE mode for advanced operations
4. Monitor real-time status and readings.

### Useful Resources

- [Flutter Documentation](https://docs.flutter.dev/)
- [Flutter Launcher Icons Package](https://pub.dev/packages/flutter_launcher_icons)

## Contributing

Feel free to submit issues or pull requests.

## License

This project is licensed under the MIT License - see the LICENSE file for details.
