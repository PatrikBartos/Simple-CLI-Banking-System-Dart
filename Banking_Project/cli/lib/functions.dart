import 'dart:io';

String getChoice() {
  print('Bitte waehle eine Option aus:');
  print(
    '1.Kontostand anzeigen\n2.Geld einzahlen\n3.Geld abheben\n4.Transaktionen anzeigen\n5.Transfer\n6.Account wechseln\n7.Abbrechen',
  );
  return stdin.readLineSync() ?? "";
}

double readDouble() {
  print("Bitte gebe einen gewünschten Betrag an:");
  final input = stdin.readLineSync();

  if (input == null) {
    throw FormatException('Keine gültige Eingabe.');
  }

  final value = double.tryParse(input);

  if (value == null) {
    throw FormatException('Keine gültige Eingabe.');
  }

  return value;
}

({String target, double amount}) transferFunction() {
  print("Bitte Transfer Ziel angeben:");
  final target = stdin.readLineSync();

  if (target == null) {
    throw FormatException("Transfer Ziel ungültig.");
  }

  print("Bitte gebe einen gewünschten Betrag an:");
  final amount = stdin.readLineSync();

  if (amount == null) {
    throw FormatException("Keine gültige Eingabe.");
  }

  final value = double.tryParse(amount);

  if (value == null) {
    throw FormatException("Keine gültige Eingabe.");
  }

  return (target: target, amount: value);
}
