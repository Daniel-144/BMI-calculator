import 'dart:ffi';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:item_count_number_button/item_count_number_button.dart';

void main() => runApp(const MaterialApp(
      home: HomePage(),
    ));

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _gender = 0, _height = 168, _age = 20, _weight = 68;
  var _bmiValue = 0.0;
  String msg = "";
  Color fontColor = Colors.black;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("BMI Calculator"),
        centerTitle: true,
      ),
      body: _buildUI(),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            _bmiValue = _weight / pow(_height / 100, 2);
          });

          if (_bmiValue > 25) {
            setState(() {
              msg = "You're Overweight!!";
              fontColor = const Color.fromARGB(255, 248, 159, 25);
            });
          } else if (_bmiValue < 18) {
            setState(() {
              msg = "You're Underweight!!";
              fontColor = const Color.fromARGB(255, 248, 70, 67);
            });
          } else {
            setState(() {
              msg = "You're Healthy!!";
              fontColor = const Color.fromARGB(255, 68, 192, 74);
            });
          }
        },
        child: const Icon(Icons.calculate),
      ),
    );
  }

  Widget _buildUI() {
    return Column(
      children: [
        _genderSelection(),
        _heightInput(),
        _weightAndAgeInput(),
        _bmi(),
        _result(),
      ],
    );
  }

  Widget _genderSelection() {
    return Container(
      margin: EdgeInsets.all(10.0),
      padding: EdgeInsets.symmetric(vertical: 10.0),
      decoration: BoxDecoration(
          color: Colors.grey[200], borderRadius: BorderRadius.circular(15)),
      child: Row(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Column(
            children: [
              IconButton(
                iconSize: 60,
                onPressed: () {
                  setState(() {
                    _gender = 0;
                  });
                },
                icon: Icon(
                  Icons.male,
                  color: _gender == 0 ? Colors.blue[400] : Colors.black,
                ),
              ),
              Text(
                "Male",
                style: TextStyle(
                  fontSize: 25,
                  color: _gender == 0 ? Colors.blue[400] : Colors.black,
                ),
              ),
            ],
          ),
          Column(
            children: [
              IconButton(
                iconSize: 60,
                onPressed: () {
                  setState(() {
                    _gender = 1;
                  });
                },
                icon: Icon(
                  Icons.female,
                  color: _gender == 1 ? Colors.pink[300] : Colors.black,
                ),
              ),
              Text(
                "Female",
                style: TextStyle(
                  fontSize: 25,
                  color: _gender == 1 ? Colors.pink[300] : Colors.black,
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget _heightInput() {
    return Container(
      margin: const EdgeInsets.all(10.0),
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      decoration: BoxDecoration(
          color: Colors.grey[200], borderRadius: BorderRadius.circular(15)),
      child: Column(
        children: [
          const Text(
            "Height",
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
            ),
          ),
          Slider(
              min: 0,
              max: 300,
              divisions: 300,
              activeColor: _gender == 0 ? Colors.blue[400] : Colors.pink[300],
              value: _height.toDouble(),
              onChanged: (value) {
                setState(() {
                  _height = value.toInt();
                });
              }),
          Text(
            "$_height cm",
            style: const TextStyle(
              fontSize: 15,
            ),
          ),
        ],
      ),
    );
  }

  Widget _weightAndAgeInput() {
    return Row(
      children: [
        _weightInput(),
        _ageInput(),
      ],
    );
  }

  Widget _weightInput() {
    return Container(
      margin: const EdgeInsets.all(10.0),
      padding: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 10.0),
      decoration: BoxDecoration(
          color: Colors.grey[200], borderRadius: BorderRadius.circular(15)),
      child: Column(
        children: [
          const Text(
            "Weight",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          ItemCount(
              buttonSizeHeight: 30,
              buttonSizeWidth: 58,
              color: _gender == 0 ? Colors.blue[400] : Colors.pink[300],
              initialValue: _weight,
              minValue: 15,
              maxValue: 350,
              onChanged: (value) {
                setState(() {
                  _weight = value.toInt();
                });
              },
              decimalPlaces: 0),
        ],
      ),
    );
  }

  Widget _ageInput() {
    return Container(
      margin: const EdgeInsets.all(10.0),
      padding: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 10.0),
      decoration: BoxDecoration(
          color: Colors.grey[200], borderRadius: BorderRadius.circular(15)),
      child: Column(
        children: [
          const Text(
            "Age",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          ItemCount(
              buttonSizeHeight: 30,
              buttonSizeWidth: 58,
              color: _gender == 0 ? Colors.blue[400] : Colors.pink[300],
              initialValue: _age,
              minValue: 1,
              maxValue: 150,
              onChanged: (value) {
                setState(() {
                  _age = value.toInt();
                });
              },
              decimalPlaces: 0),
        ],
      ),
    );
  }

  Widget _bmi() {
    return Container(
      margin: const EdgeInsets.all(10.0),
      padding: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 10.0),
      decoration: BoxDecoration(
          color: Colors.grey[200], borderRadius: BorderRadius.circular(15)),
      child: Text(
        "BMI: ${_bmiValue.toStringAsFixed(1)}",
        style: TextStyle(fontSize: 20),
      ),
    );
  }

  Widget _result() {
    return Container(
      margin: const EdgeInsets.only(top: 20),
      child: Text(
        "${msg}",
        style: TextStyle(
          color: fontColor,
          fontSize: 30,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
