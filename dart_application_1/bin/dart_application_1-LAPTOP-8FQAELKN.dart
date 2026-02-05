import 'dart:io';
import 'dart:math';

void main() {
  print('Доступные операторы');
  print('Арифметические: + - * / ~/ % pow');
  print('Операторы сравнения: == != > < >= <=');
  print('Логические операторы: && || !');
  
  stdout.write('Введите операцию (действие)');
  String op = stdin.readLineSync()!;
  
  if (op == '+' || op == '-' || op == '*' || op == '/' || op == '~/' || op == '%' || op == 'pow') {

    stdout.write('Введите первое число');
    double a = double.parse(stdin.readLineSync()!);
    stdout.write('Введите второе число');
    double b = double.parse(stdin.readLineSync()!);
    
    switch (op) {
      case '+': 
          print(a + b); 
          break;
      case '-': 
          print(a - b); break;
      case '*': 
          print(a * b); 
          break;
      case '/':
        if (b != 0) {
          print(a / b);
        } else {
          print('Деление на 0');
        }
        break;
      case '~/':
        if (b != 0) {
          print(a ~/ b);
        } else {
          print('Деление на 0');
        }
        break;
      case '%': 
          print(a % b); 
          break;
      case 'pow': 
          print(pow(a, b)); 
          break;
    }
  } 
  else if (op == '==' || op == '!=' || op == '>' || op == '<' || op == '>=' || op == '<=') {
    stdout.write('Введите первое число');
    double a = double.parse(stdin.readLineSync()!);
    stdout.write('Введите второе число');
    double b = double.parse(stdin.readLineSync()!);
    
    switch (op) {
      case '==':
          print(a == b); 
          break;
      case '!=':
          print(a != b); 
          break;
      case '>':
          print(a > b); 
          break;
      case '<':
          print(a < b); 
          break;
      case '>=':
          print(a >= b); 
          break;
      case '<=':
          print(a <= b); 
          break;
    }
  } 
  else if (op == '&&' || op == '||') {
   
    stdout.write('Введите первое число');
    bool a = stdin.readLineSync()! != '0';
    stdout.write('Введите второе число');
    bool b = stdin.readLineSync()! != '0';
    
    if (op == '&&') {
      print(a && b);
    } else {
      print(a || b);
    }
  } 
  else if (op == '!') {
    stdout.write('Введите число');
    bool a = stdin.readLineSync()! != '0';
    print(!a);
  } 
  else {
    print('Неизвестная операция');
  }
}