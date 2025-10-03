import 'dart:convert';
import 'package:http/http.dart' as http;

class ThingerService {
  final String username = 'TWAIPL-01';
  final String deviceId = 'esp32_device';

  final String accessToken =
      'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJqdGkiOiJmbHV0dGVyX2FwcCIsInN2ciI6ImFwLW5vcnRoZWFzdC5hd3MudGhpbmdlci5pbyIsInVzciI6IlRXQUlQTC0wMSJ9.AdRnNapPjPm2Knq9shCNQtKAx2M7jfK4Jz0e7ZAEhR8';

  /// Generic method to call any resource
  Uri getResourceUrl(String resource) => Uri.parse(
    'https://api.thinger.io/v2/users/$username/devices/$deviceId/$resource',
  );

  /// START/STOP Control
  Future<bool> setStartStop(bool value) async {
    try {
      final response = await http.post(
        getResourceUrl('start_stop'),
        headers: {
          'Authorization': 'Bearer $accessToken',
          'Content-Type': 'application/json',
        },
        body: jsonEncode(value),
      );
      return response.statusCode == 200;
    } catch (e) {
      print('Error sending start/stop: $e');
      return false;
    }
  }

  Future<bool?> getStartStopState() async {
    try {
      final response = await http.get(
        getResourceUrl('start_stop'),
        headers: {'Authorization': 'Bearer $accessToken'},
      );
      if (response.statusCode == 200) {
        if (response.body.trim().isEmpty) return null; // Fix for empty response
        return jsonDecode(response.body) as bool;
      }
    } catch (e) {
      print('Error getting start/stop state: $e');
    }
    return null;
  }

  /// Channel Selection
  Future<bool> selectChannel(String channel) async {
    try {
      final response = await http.post(
        getResourceUrl('select_channel'),
        headers: {
          'Authorization': 'Bearer $accessToken',
          'Content-Type': 'application/json',
        },
        body: jsonEncode(channel),
      );
      return response.statusCode == 200;
    } catch (e) {
      print('Error selecting channel: $e');
      return false;
    }
  }

  /// Charge Hold Control
  Future<bool> setChargeHold(int value) async {
    try {
      final response = await http.post(
        getResourceUrl('charge_hold'),
        headers: {
          'Authorization': 'Bearer $accessToken',
          'Content-Type': 'application/json',
        },
        body: jsonEncode(value),
      );
      return response.statusCode == 200;
    } catch (e) {
      print('Error setting charge hold: $e');
      return false;
    }
  }

  Future<int?> getChargeHoldState() async {
    try {
      final response = await http.get(
        getResourceUrl('charge_hold'),
        headers: {'Authorization': 'Bearer $accessToken'},
      );
      if (response.statusCode == 200) {
        if (response.body.trim().isEmpty) return null; // Fix for empty response
        return jsonDecode(response.body) as int;
      }
    } catch (e) {
      print('Error getting charge hold state: $e');
    }
    return null;
  }

  /// Fetch the latest RS232 reading from the device
  Future<String?> getLatestReading() async {
    try {
      final response = await http.get(
        getResourceUrl('latest_reading'),
        headers: {'Authorization': 'Bearer $accessToken'},
      );
      if (response.statusCode == 200) {
        return response.body.toString();
      }
    } catch (e) {
      print('Error fetching latest reading: $e');
    }
    return null;
  }

  /// KVE Command (Toggle via sending '1')
  Future<bool> toggleKve() async {
    try {
      final response = await http.post(
        getResourceUrl('kve'),
        headers: {
          'Authorization': 'Bearer $accessToken',
          'Content-Type': 'application/json',
        },
        body: jsonEncode(1), // Always send 1
      );
      return response.statusCode == 200;
    } catch (e) {
      print('Error sending KVE command: $e');
      return false;
    }
  }

  Future<String?> getKveData() async {
    try {
      final response = await http.get(
        getResourceUrl('kve_data'),
        headers: {'Authorization': 'Bearer $accessToken'},
      );
      if (response.statusCode == 200) {
        return response.body.toString();
      }
    } catch (e) {
      print('Error fetching kve data: $e');
    }
    return null;
  }

  Future<bool> setKveState(int value) async {
    // value: 1 = start, 0 = stop
    try {
      final response = await http.post(
        getResourceUrl('kve'),
        headers: {
          'Authorization': 'Bearer $accessToken',
          'Content-Type': 'application/json',
        },
        body: jsonEncode(value),
      );
      return response.statusCode == 200;
    } catch (e) {
      print('Error setting KVE state: $e');
      return false;
    }
  }
}
