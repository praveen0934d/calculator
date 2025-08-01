import 'package:calculator/resuable_widgets/resuable_widgets.dart';
import 'package:flutter/material.dart';
import 'package:expressions/expressions.dart';

class CaluculatorScreen extends StatefulWidget {
  const CaluculatorScreen({super.key});

  @override
  State<CaluculatorScreen> createState() => _CaluculatorScreenState();
}

class _CaluculatorScreenState extends State<CaluculatorScreen> {
  String equation = "";
  String result = "";

  String evaluateExpression(String expression_eval) {
    final expression = Expression.parse(expression_eval);
    final evaluator = const ExpressionEvaluator();
    final context = <String, dynamic>{};

    final value = evaluator.eval(expression, context);
    result = value.toString();
    return result;
  }

  String processPercent(String expression) {
    final percentPattern = RegExp(r'(\d+)([%])');
    final matches = percentPattern.allMatches(expression);

    for (final match in matches) {
      final percentValue = match.group(1)!; // like 9
      final beforeMatch = expression.substring(0, match.start);

      // Find the previous number (e.g., 100 before `- 9%`)
      final lastNumberMatch = RegExp(
        r'(\d+\.?\d*)\s*[\+\-\*/]\s*$',
      ).firstMatch(beforeMatch);

      if (lastNumberMatch != null) {
        final baseValue = lastNumberMatch.group(1)!; // like 100
        final replaceWith = "($baseValue * $percentValue / 100)";
        expression = expression.replaceRange(
          match.start,
          match.end,
          replaceWith,
        );
      } else {
        // Fallback: replace 9% with (9 / 100)
        expression = expression.replaceRange(
          match.start,
          match.end,
          "($percentValue / 100)",
        );
      }
    }

    return expression;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey,
      body: Column(
        children: [
          Container(
            height: MediaQuery.of(context).size.height * 0.45,
            width: MediaQuery.of(context).size.width,
            color: Colors.white,
            child: Stack(
              children: [
                Positioned(
                  bottom: 10,
                  right: 10,
                  child: Text(equation, style: TextStyle(fontSize: 50)),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Padding(
              padding: const EdgeInsets.only(top : 13),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  SizedBox(
                    width: 70,
                    height: 70,
                    child: resuableButton(context, "AC", () {
                      setState(() {
                        equation = " ";
                      });
                    }),
                  ),
                  SizedBox(
                    width: 70,
                    height: 70,
                    child: resuableButton(context, "%", () {
                      setState(() {
                        equation += "%";
                      });
                    }),
                  ),
                  SizedBox(
                    width: 70,
                    height: 70,
                    child: resuableButton(context, "⌫", () {
                      setState(() {
                        if (equation.isNotEmpty) {
                          equation = equation.substring(0, equation.length - 1);
                        }
                      });
                    }),
                  ),
                  SizedBox(
                    width: 70,
                    height: 70,
                    child: resuableButton(context, "/", () {
                      setState(() {
                        equation += "/";
                      });
                    }),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                SizedBox(
                  width: 70,
                  height: 70,
                  child: resuableButton(context, "7", () {
                    setState(() {
                      equation += "7";
                    });
                  }),
                ),
                SizedBox(
                  width: 70,
                  height: 70,
                  child: resuableButton(context, "8", () {
                    setState(() {
                      equation += "8";
                    });
                  }),
                ),
                SizedBox(
                  width: 70,
                  height: 70,
                  child: resuableButton(context, "9", () {
                    setState(() {
                      equation += "9";
                    });
                  }),
                ),
                SizedBox(
                  width: 70,
                  height: 70,
                  child: resuableButton(context, "*", () {
                    setState(() {
                      equation += "*";
                    });
                  }),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                SizedBox(
                  width: 70,
                  height: 70,
                  child: resuableButton(context, "4", () {
                    setState(() {
                      equation += "4";
                    });
                  }),
                ),
                SizedBox(
                  width: 70,
                  height: 70,
                  child: resuableButton(context, "5", () {
                    setState(() {
                      equation += "5";
                    });
                  }),
                ),
                SizedBox(
                  width: 70,
                  height: 70,
                  child: resuableButton(context, "6", () {
                    setState(() {
                      equation += "6";
                    });
                  }),
                ),
                SizedBox(
                  width: 70,
                  height: 70,
                  child: resuableButton(context, "-", () {
                    setState(() {
                      equation += "-";
                    });
                  }),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                SizedBox(
                  width: 70,
                  height: 70,
                  child: resuableButton(context, "1", () {
                    setState(() {
                      equation += "1";
                    });
                  }),
                ),
                SizedBox(
                  width: 70,
                  height: 70,
                  child: resuableButton(context, "2", () {
                    setState(() {
                      equation += "2";
                    });
                  }),
                ),
                SizedBox(
                  width: 70,
                  height: 70,
                  child: resuableButton(context, "3", () {
                    setState(() {
                      equation += "3";
                    });
                  }),
                ),
                SizedBox(
                  width: 70,
                  height: 70,
                  child: resuableButton(context, "+", () {
                    setState(() {
                      equation += "+";
                    });
                  }),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                SizedBox(
                  width: 70,
                  height: 70,
                  child: resuableButton(context, "00", () {
                    setState(() {
                      equation += "00";
                    });
                  }),
                ),
                SizedBox(
                  width: 70,
                  height: 70,
                  child: resuableButton(context, "0", () {
                    setState(() {
                      equation += "0";
                    });
                  }),
                ),
                SizedBox(
                  width: 70,
                  height: 70,
                  child: resuableButton(context, ".", () {
                    setState(() {
                      equation += ".";
                    });
                  }),
                ),
                SizedBox(
                  width: 70,
                  height: 70,
                  child: resuableButton(context, "=", () {
                    setState(() {
                      if (equation != " ") {
                        String equationwithpercent = processPercent(equation);
                        equation = evaluateExpression(equationwithpercent);
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              "Enter equation",
                              style: TextStyle(color: Colors.red),
                            ),
                            duration: Duration(seconds: 2),
                          ),
                        );
                      }
                    });
                  }),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
