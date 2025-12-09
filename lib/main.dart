import 'package:flutter/material.dart';

void main() {
  runApp(const FlutterCalculate());
}

class FlutterCalculate extends StatelessWidget {
  const FlutterCalculate({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "计算器",
      theme: ThemeData(
        primarySwatch: Colors.blue,
        brightness: Brightness.light,
        fontFamily: "Roboto",
      ),
      home: CalculatorScreen(),
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String _input = '0';
  String _result = '';
  String _operation = '';
  double _num1 = 0;
  bool _isOperationClicked = false;
  String _history = '';
  String _currentCalculation = '';
  bool _isResultShown = false;

  void _onNumClick(String value) {
    if (_input == '0' || _isOperationClicked || _isResultShown) {
      _input = value;
      _isOperationClicked = false;

      if (_isResultShown) {
        _result = '';
        _currentCalculation = '';
        _operation = '';
        _num1 = 0;
      }
      _isResultShown = false;
    } else {
      _input += value;
    }
    if (_operation.isNotEmpty) {
      _currentCalculation = '${_num1.toString()} $_operation $_input';
    }
    setState(() {});
  }

  void _onOperationClicked(String operation) {
    if (_isResultShown) {
      _result = '';
      _isResultShown = false;
      _currentCalculation = '';
    }
    _num1 = double.parse(_input);
    _operation = operation;
    _isOperationClicked = true;

    _currentCalculation = '${_num1.toString()} $_operation';
    setState(() {});
  }

  void _onEqualClicked() {
    double num2 = double.parse(_input);
    double result = 0;
    String fullCalculation = '${_num1.toString()} $_operation $num2';

    switch (_operation) {
      case '+':
        result = _num1 + num2;
        break;
      case '-':
        result = _num1 - num2;
        break;
      case '*':
        result = _num1 * num2;
        break;
      case '/':
        if (num2 == 0) {
          _result = 'Error';
          _isResultShown = true;
          _history = '$fullCalculation Error';
          _input = '0';
          _currentCalculation = '';
          break;
        }
        result = _num1 / num2;
        break;
      default:
        result = 0;
        break;
    }

    _result =
        result == result.toInt()
            ? result.toInt().toString()
            : result.toString();
    _history = '$fullCalculation = $_result';
    _input = '0';
    _currentCalculation = '';
    _isResultShown = true;
    _operation = '';
    setState(() {});
  }

  void _onClearClicked() {
    _input = '0';
    _result = '';
    _operation = '';
    _num1 = 0;
    _isOperationClicked = false;
    _currentCalculation = '';
    _isResultShown = false;
    setState(() {});
  }

  void _onBackspaceClicked() {
    if (_input.isNotEmpty) {
      _input = _input.substring(0, _input.length - 1);
      if (_input.isEmpty) {
        _input = '0';
      }
    }
    setState(() {});
  }

  void _onDecimalClicked() {
    if (!_input.contains('.')) {
      _input += '.';
    }
    setState(() {});
  }

  Widget _buildButton(
    String text,
    Color textColor,
    Color buttonColor,
    VoidCallback onPressed,
  ) {
    bool isWidgetButton = text == '0';
    return Expanded(
      flex: isWidgetButton ? 2 : 1,

      child: Padding(
        padding: EdgeInsets.all(6),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: buttonColor,
            foregroundColor: textColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
            ),
            padding: EdgeInsets.all(20),
            elevation: 4,
          ),
          onPressed: onPressed,
          child: Text(
            text,
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final Color backGroundColor = Color(0xfff5f5f5);
    final Color displayColor = Colors.white;
    final Color operatorButtonColor = Color(0xff5b86e5);
    final Color numberButtonColor = Colors.white;
    final Color functionButtonColor = Color(0xffe0e0e0);

    final Color numberTextColor = Colors.black87;
    final Color operatorTextColor = Colors.white;
    final Color functionTextColor = Colors.black87;

    return Scaffold(
      backgroundColor: backGroundColor,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              flex: 5,
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.all(24),
                margin: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: displayColor,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                      offset: Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    if (_history.isNotEmpty)
                      Text(
                        _history,
                        style: TextStyle(fontSize: 18, color: Colors.grey),
                        textAlign: TextAlign.end,
                      ),
                    SizedBox(height: 8),
                    if (_currentCalculation.isNotEmpty)
                      Text(
                        _currentCalculation,
                        style: TextStyle(
                          fontSize: 24,
                          color: Colors.grey[700],
                          fontWeight: FontWeight.w500,
                        ),
                        textAlign: TextAlign.end,
                      ),
                    SizedBox(height: 8),
                    if (_result.isNotEmpty)
                      Text(
                        "= $_result",
                        style: TextStyle(
                          fontSize: 32,
                          color: operatorButtonColor,
                          fontWeight: FontWeight.w500,
                        ),
                        textAlign: TextAlign.end,
                      ),
                    Text(
                      _input,
                      style: TextStyle(
                        fontSize: 48,
                        color: Colors.black87,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.end,
                    ),
                  ],
                ),
              ),
            ),

            Expanded(
              flex: 5,
              child: Container(
                padding: EdgeInsets.all(12),
                child: Column(
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          _buildButton(
                            "CC",
                            functionTextColor,
                            functionButtonColor,
                            _onClearClicked,
                          ),
                          _buildButton(
                            "C",
                            functionTextColor,
                            functionButtonColor,
                            _onBackspaceClicked,
                          ),
                          _buildButton(
                            "%",
                            functionTextColor,
                            functionButtonColor,
                            () {
                              double temp = double.parse(_input) / 100;
                              _input = temp.toString();
                              setState(() {});
                            },
                          ),
                          _buildButton(
                            "/",
                            operatorTextColor,
                            operatorButtonColor,
                            () => _onOperationClicked("/"),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Row(
                        children: [
                          _buildButton(
                            "7",
                            numberTextColor,
                            numberButtonColor,
                            () => _onNumClick("7"),
                          ),
                          _buildButton(
                            "8",
                            numberTextColor,
                            numberButtonColor,
                            () => _onNumClick("8"),
                          ),
                          _buildButton(
                            "9",
                            numberTextColor,
                            numberButtonColor,
                            () => _onNumClick("9"),
                          ),
                          _buildButton(
                            "*",
                            operatorTextColor,
                            operatorButtonColor,
                            () => _onOperationClicked("*"),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Row(
                        children: [
                          _buildButton(
                            "4",
                            numberTextColor,
                            numberButtonColor,
                            () => _onNumClick("4"),
                          ),
                          _buildButton(
                            "5",
                            numberTextColor,
                            numberButtonColor,
                            () => _onNumClick("5"),
                          ),
                          _buildButton(
                            "6",
                            numberTextColor,
                            numberButtonColor,
                            () => _onNumClick("6"),
                          ),
                          _buildButton(
                            "-",
                            operatorTextColor,
                            operatorButtonColor,
                            () => _onOperationClicked("-"),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Row(
                        children: [
                          _buildButton(
                            "1",
                            numberTextColor,
                            numberButtonColor,
                            () => _onNumClick("1"),
                          ),
                          _buildButton(
                            "2",
                            numberTextColor,
                            numberButtonColor,
                            () => _onNumClick("2"),
                          ),
                          _buildButton(
                            "3",
                            numberTextColor,
                            numberButtonColor,
                            () => _onNumClick("3"),
                          ),
                          _buildButton(
                            "+",
                            operatorTextColor,
                            operatorButtonColor,
                            () => _onOperationClicked("+"),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Row(
                        children: [
                          _buildButton(
                            "0",
                            numberTextColor,
                            numberButtonColor,
                            () => _onNumClick("0"),
                          ),
                          _buildButton(
                            ".",
                            numberTextColor,
                            numberButtonColor,
                            () => _onDecimalClicked(),
                          ),
                          _buildButton(
                            "=",
                            operatorTextColor,
                            operatorButtonColor,
                            () => _onEqualClicked(),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
