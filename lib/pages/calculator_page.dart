import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:math_expressions/math_expressions.dart';

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  String _input = "";
  String _result = "0";

  void _onPressed(String text) {
    setState(() {
      if (text == "C") {
        _input = "";
        _result = "0";
      } else if (text == "=") {
        _calculate();
      } else if (text == "+/-") {
        if (_input.isNotEmpty && _input != "0") {
          if (_input.startsWith("-")) {
            _input = _input.substring(1);
          } else {
            _input = "-$_input";
          }
        }
      } else {
        _input += text;
      }
    });
  }

  void _calculate() {
    try {
      if (_input.isEmpty) return;
      Parser p = Parser();
      String finalInput = _input.replaceAll('x', '*').replaceAll('÷', '/').replaceAll(',', '.');
      Expression exp = p.parse(finalInput);
      ContextModel cm = ContextModel();
      double eval = exp.evaluate(EvaluationType.REAL, cm);
      
      // Menghilangkan .0 jika hasilnya bilangan bulat
      _result = eval % 1 == 0 ? eval.toInt().toString() : eval.toStringAsFixed(2);
    } catch (e) {
      _result = "Error";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea( // Memastikan konten tidak terpotong notch/status bar
        child: Column(
          children: [
            // 1. Display Area (Dibuat lebih fleksibel)
            Expanded(
              flex: 2,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                alignment: Alignment.bottomRight,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      reverse: true,
                      child: Text(
                        _input,
                        style: GoogleFonts.poppins(fontSize: 28, color: Colors.grey[600]),
                      ),
                    ),
                    const SizedBox(height: 5),
                    // FittedBox agar teks hasil mengecil otomatis jika kepanjangan
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        _result,
                        style: GoogleFonts.poppins(
                          fontSize: 60, 
                          fontWeight: FontWeight.bold, 
                          color: Colors.black87
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const Divider(height: 1, indent: 20, endIndent: 20),

            // 2. Button Area (Menggunakan AspectRatio agar tombol tetap bulat)
            Expanded(
              flex: 5,
              child: Container(
                padding: const EdgeInsets.all(16),
                child: GridView.builder(
                  physics: const NeverScrollableScrollPhysics(), // Mematikan scroll internal grid
                  itemCount: _buttons.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                  ),
                  itemBuilder: (context, index) {
                    return _buildCalcButton(_buttons[index]);
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  final List<String> _buttons = [
    "C", "()", "%", "÷",
    "7", "8", "9", "x",
    "4", "5", "6", "-",
    "1", "2", "3", "+",
    "+/-", "0", ",", "="
  ];

  Widget _buildCalcButton(String text) {
    bool isOperator = "() % ÷ x - + =".contains(text);
    bool isEqual = text == "=";
    bool isClear = text == "C";

    return InkWell(
      onTap: () => _onPressed(text),
      borderRadius: BorderRadius.circular(50),
      child: Container(
        decoration: BoxDecoration(
          color: isEqual 
              ? Colors.green 
              : (isOperator ? Colors.grey[100] : Colors.grey[50]),
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 4,
              offset: const Offset(0, 2),
            )
          ],
        ),
        child: Center(
          child: Text(
            text,
            style: GoogleFonts.poppins(
              fontSize: 22,
              fontWeight: FontWeight.w600,
              color: isEqual 
                  ? Colors.white 
                  : (isClear ? Colors.redAccent : (isOperator ? Colors.green : Colors.black87)),
            ),
          ),
        ),
      ),
    );
  }
}