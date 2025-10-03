import 'package:flutter/material.dart';
import 'thinger_service.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TestMonitor Controller',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        brightness: Brightness.light,
        fontFamily: 'Roboto',
      ),
      home: LoginPage(),
    );
  }
}

// Login Page
class LoginPage extends StatefulWidget {
  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage>
    with SingleTickerProviderStateMixin {
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;
  bool _obscurePassword = true;
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 800),
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeIn),
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _login() {
    if (_usernameController.text == 'TWAIPL' &&
        _passwordController.text == '1234') {
      setState(() => _isLoading = true);
      Future.delayed(Duration(milliseconds: 800), () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => ControlDashboard()),
        );
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Invalid credentials!'),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF667eea), Color(0xFF764ba2)],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(24.0),
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Logo/Icon
                    Container(
                      padding: EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.settings_input_component,
                        size: 80,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 30),

                    // Title
                    Text(
                      'TestMonitor Controller',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'TestMonitor Management',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.white.withOpacity(0.9),
                      ),
                    ),
                    SizedBox(height: 50),

                    // Login Card
                    Container(
                      padding: EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 20,
                            offset: Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          // Username Field
                          TextField(
                            controller: _usernameController,
                            decoration: InputDecoration(
                              labelText: 'Username',
                              prefixIcon: Icon(
                                Icons.person,
                                color: Color(0xFF667eea),
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(
                                  color: Color(0xFF667eea),
                                  width: 2,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 20),

                          // Password Field
                          TextField(
                            controller: _passwordController,
                            obscureText: _obscurePassword,
                            decoration: InputDecoration(
                              labelText: 'Password',
                              prefixIcon: Icon(
                                Icons.lock,
                                color: Color(0xFF667eea),
                              ),
                              suffixIcon: IconButton(
                                icon: Icon(
                                  _obscurePassword
                                      ? Icons.visibility_off
                                      : Icons.visibility,
                                  color: Colors.grey,
                                ),
                                onPressed: () {
                                  setState(() {
                                    _obscurePassword = !_obscurePassword;
                                  });
                                },
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(
                                  color: Color(0xFF667eea),
                                  width: 2,
                                ),
                              ),
                            ),
                            onSubmitted: (_) => _login(),
                          ),
                          SizedBox(height: 30),

                          // Login Button
                          SizedBox(
                            width: double.infinity,
                            height: 50,
                            child: ElevatedButton(
                              onPressed: _isLoading ? null : _login,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Color(0xFF667eea),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                elevation: 5,
                              ),
                              child: _isLoading
                                  ? SizedBox(
                                      height: 20,
                                      width: 20,
                                      child: CircularProgressIndicator(
                                        color: Colors.white,
                                        strokeWidth: 2,
                                      ),
                                    )
                                  : Text(
                                      'Login',
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 20),

                    // Hint Text
                    // Text(
                    //   'Default: TWAIPL / 1234',
                    //   style: TextStyle(
                    //     color: Colors.white.withOpacity(0.7),
                    //     fontSize: 12,
                    //   ),
                    // ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// Control Dashboard
class ControlDashboard extends StatefulWidget {
  @override
  _ControlDashboardState createState() => _ControlDashboardState();
}

String _latestReading = 'No data';

class _ControlDashboardState extends State<ControlDashboard> {
  final ThingerService _thinger = ThingerService();

  int? _kveState; // 1 or 0
  String _kveData = "";
  bool? _startStopState;
  int? _chargeHoldState;
  String _selectedChannel = '00';
  bool _loading = false;
  String? _connectionError;

  @override
  void initState() {
    super.initState();
    _refreshStates();
  }

  Future<void> _refreshStates() async {
    setState(() {
      _loading = true;
      _connectionError = null;
    });

    try {
      final startStop = await _thinger.getStartStopState();
      final chargeHold = await _thinger.getChargeHoldState();
      final latestReading = await _thinger.getLatestReading();
      final kveData = await _thinger.getKveData();
      // Get KVE state
      final kveState = await _thinger.getKveData() != null ? 1 : 0;

      setState(() {
        _startStopState = startStop;
        _chargeHoldState = chargeHold;
        _latestReading = latestReading ?? 'No data';
        _kveData = kveData ?? '';
        _kveState = kveState;
        _loading = false;
        _connectionError = null;
      });
    } catch (e) {
      setState(() {
        _loading = false;
        _connectionError =
            "Connect Module to WiFi properly and retry.\nPress refresh to retry connection.";
      });
    }
  }

  Future<void> _setStartStop(bool value) async {
    setState(() => _loading = true);
    final success = await _thinger.setStartStop(value);
    if (success) {
      setState(() => _startStopState = value);
      _showSnackBar(
        value ? 'Started successfully' : 'Stopped successfully',
        Colors.green,
      );
    } else {
      _showSnackBar('Failed to update', Colors.red);
    }
    setState(() => _loading = false);
  }

  Future<void> _selectChannel(String channel) async {
    setState(() => _loading = true);
    final success = await _thinger.selectChannel(channel);
    if (success) {
      setState(() => _selectedChannel = channel);
      _showSnackBar('Channel $channel selected', Colors.blue);
    } else {
      _showSnackBar('Failed to select channel', Colors.red);
    }
    setState(() => _loading = false);
  }

  Future<void> _setChargeHold(bool value) async {
    setState(() => _loading = true);
    final success = await _thinger.setChargeHold(value ? 1 : 0);
    if (success) {
      setState(() => _chargeHoldState = value ? 1 : 0);
      _showSnackBar(
        value ? 'Charge hold activated' : 'Charge hold deactivated',
        Colors.orange,
      );
    } else {
      _showSnackBar('Failed to update charge hold', Colors.red);
    }
    setState(() => _loading = false);
  }

  Future<void> _triggerKve() async {
    setState(() => _loading = true);
    final success = await _thinger.toggleKve();
    setState(() => _loading = false);
    if (success) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => KveScreen(thinger: _thinger)),
      ).then((_) {
        // When returning, set KVE state to off
        _thinger.setKveState(0);
        _refreshStates();
      });
    } else {
      _showSnackBar('Failed to trigger KVE', Colors.red);
    }
  }

  void _showSnackBar(String message, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: color,
        behavior: SnackBarBehavior.floating,
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_connectionError != null) {
      return Scaffold(
        appBar: AppBar(title: Text("Connection Error")),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.wifi_off, color: Colors.red, size: 60),
                SizedBox(height: 20),
                Text(
                  _connectionError!,
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18, color: Colors.red),
                ),
                SizedBox(height: 30),
                ElevatedButton.icon(
                  onPressed: _loading ? null : _refreshStates,
                  icon: Icon(Icons.refresh),
                  label: Text("Retry Connection"),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                ),
              ],
            ),
          ),
        ),
      );
    }

    // Normal dashboard UI
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF667eea), Color(0xFFf5f7fa)],
            stops: [0.0, 0.3],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header
              Padding(
                padding: EdgeInsets.all(20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'TestMonitor Controller',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'TestMonitor Control Panel',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.white.withOpacity(0.9),
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        IconButton(
                          icon: Icon(Icons.refresh, color: Colors.white),
                          onPressed: _loading ? null : _refreshStates,
                        ),
                        IconButton(
                          icon: Icon(Icons.logout, color: Colors.white),
                          onPressed: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => LoginPage(),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Content
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Color(0xFFf5f7fa),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(30),
                      topRight: Radius.circular(30),
                    ),
                  ),
                  child: _loading
                      ? Center(child: CircularProgressIndicator())
                      : SingleChildScrollView(
                          padding: EdgeInsets.all(20),
                          child: Column(
                            children: [
                              _buildStatusCard(),
                              SizedBox(height: 20),
                              _buildStartStopCard(),
                              SizedBox(height: 20),
                              _buildChannelCard(),
                              SizedBox(height: 20),
                              _buildChargeHoldCard(),
                              SizedBox(height: 20),
                              _buildKveCard(), // 👈 New
                            ],
                          ),
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatusCard() {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.info_outline, color: Color(0xFF667eea)),
              SizedBox(width: 10),
              Text(
                'System Status',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildStatusItem(
                'Test Status',
                _startStopState == true ? 'Running' : 'Stopped',
                _startStopState == true ? Colors.green : Colors.red,
              ),
              _buildStatusItem('Channel', _selectedChannel, Colors.blue),
              _buildStatusItem(
                'Charge',
                _chargeHoldState == 1 ? 'Active' : 'Inactive',
                _chargeHoldState == 1 ? Colors.orange : Colors.grey,
              ),
            ],
          ),
          SizedBox(height: 20),

          /// ✅ NEW: Latest Reading Display
          Row(
            children: [
              Icon(Icons.receipt_long, color: Colors.teal),
              SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Latest Reading: $_latestReading',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.black87,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatusItem(String label, String value, Color color) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            value,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ),
        SizedBox(height: 5),
        Text(label, style: TextStyle(fontSize: 12, color: Colors.grey[600])),
      ],
    );
  }

  Widget _buildStartStopCard() {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.play_circle_outline, color: Color(0xFF667eea)),
              SizedBox(width: 10),
              Text(
                'Test Control',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: _loading ? null : () => _setStartStop(true),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    padding: EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.play_arrow, color: Colors.white),
                      SizedBox(width: 8),
                      Text(
                        'START',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(width: 15),
              Expanded(
                child: ElevatedButton(
                  onPressed: _loading ? null : () => _setStartStop(false),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    padding: EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.stop, color: Colors.white),
                      SizedBox(width: 8),
                      Text(
                        'STOP',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildChannelCard() {
    TextEditingController _channelController = TextEditingController(
      text: _selectedChannel,
    );

    bool isBlocked = _startStopState == true || _chargeHoldState == 1;

    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.grid_view, color: Color(0xFF667eea)),
              SizedBox(width: 10),
              Text(
                'Manual Channel Entry',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          SizedBox(height: 15),
          TextField(
            controller: _channelController,
            keyboardType: TextInputType.number,
            maxLength: 2,
            enabled: !isBlocked,
            decoration: InputDecoration(
              labelText: 'Enter Channel Number',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              counterText: '',
              filled: isBlocked,
              fillColor: isBlocked ? Colors.grey[200] : null,
            ),
          ),
          SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: _loading || isBlocked
                  ? null
                  : () {
                      final input = _channelController.text.trim();
                      if (input.isNotEmpty &&
                          input.length == 2 &&
                          int.tryParse(input) != null) {
                        _selectChannel(input);
                      } else {
                        _showSnackBar('Enter channel number', Colors.red);
                      }
                    },
              icon: Icon(Icons.send),
              label: Text('Set Channel'),
              style: ElevatedButton.styleFrom(
                backgroundColor: isBlocked ? Colors.grey : Color(0xFF667eea),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                padding: EdgeInsets.symmetric(vertical: 15),
              ),
            ),
          ),
          if (isBlocked)
            Container(
              margin: EdgeInsets.only(top: 10),
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.red.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  Icon(Icons.block, color: Colors.red, size: 20),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Channel entry is blocked until you stop the test and turn off charge hold.',
                      style: TextStyle(color: Colors.red[800], fontSize: 12),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildChargeHoldCard() {
    bool isActive = _chargeHoldState == 1;

    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.battery_charging_full, color: Color(0xFF667eea)),
              SizedBox(width: 10),
              Text(
                'Charge Hold',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                isActive ? 'Charge Hold Active' : 'Charge Hold Inactive',
                style: TextStyle(fontSize: 16, color: Colors.grey[700]),
              ),
              Switch(
                value: isActive,
                onChanged: _loading ? null : (value) => _setChargeHold(value),
                activeColor: Colors.orange,
              ),
            ],
          ),
          if (isActive)
            Container(
              margin: EdgeInsets.only(top: 10),
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.orange.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  Icon(Icons.info, color: Colors.orange, size: 20),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Charge mode is currently active',
                      style: TextStyle(color: Colors.orange[800], fontSize: 12),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildKveCard() {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.terminal, color: Color(0xFF667eea)),
              SizedBox(width: 10),
              Text(
                'KVE Mode',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          SizedBox(height: 15),
          ElevatedButton.icon(
            icon: const Icon(Icons.bolt),
            label: const Text("Trigger KVE"),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.purple,
              foregroundColor: Colors.white,
            ),
            onPressed: _loading ? null : _triggerKve,
          ),
        ],
      ),
    );
  }
}

// NEW: KVE Screen
class KveScreen extends StatefulWidget {
  final ThingerService thinger;
  KveScreen({required this.thinger});

  @override
  _KveScreenState createState() => _KveScreenState();
}

class _KveScreenState extends State<KveScreen> {
  String _kveData = '';
  bool _isLoading = false;
  bool? _startStopState;

  @override
  void initState() {
    super.initState();
    _fetchKveData();
    _fetchStartStopState();
  }

  Future<void> _fetchKveData() async {
    setState(() => _isLoading = true);
    final data = await widget.thinger.getKveData();
    setState(() {
      _kveData = data ?? '';
      _isLoading = false;
    });
  }

  Future<void> _fetchStartStopState() async {
    final state = await widget.thinger.getStartStopState();
    setState(() {
      _startStopState = state;
    });
  }

  Future<void> _setStartStop(bool value) async {
    setState(() => _isLoading = true);
    final success = await widget.thinger.setStartStop(value);
    if (success) {
      setState(() => _startStopState = value);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            value ? 'Started successfully' : 'Stopped successfully',
          ),
          backgroundColor: Colors.green,
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to update'),
          backgroundColor: Colors.red,
        ),
      );
    }
    setState(() => _isLoading = false);
  }

  Future<void> _exitKve() async {
    setState(() => _isLoading = true);
    await widget.thinger.setKveState(0);
    setState(() => _isLoading = false);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("KVE Mode"),
        actions: [
          IconButton(icon: Icon(Icons.refresh), onPressed: _fetchKveData),
          IconButton(icon: Icon(Icons.exit_to_app), onPressed: _exitKve),
        ],
      ),
      body: Container(
        color: Color(0xFFF5F7FA), // Light background
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Expanded(
              child: Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: SingleChildScrollView(
                    child: Text(
                      _kveData.isNotEmpty ? _kveData : "No KVE data available.",
                      style: TextStyle(
                        color: Colors.black87,
                        fontFamily: 'monospace',
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    icon: Icon(Icons.play_arrow),
                    label: Text('START'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: _isLoading ? null : () => _setStartStop(true),
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton.icon(
                    icon: Icon(Icons.stop),
                    label: Text('STOP'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: _isLoading ? null : () => _setStartStop(false),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: Icon(Icons.exit_to_app),
                label: Text('Exit KVE'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: _isLoading ? null : _exitKve,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
