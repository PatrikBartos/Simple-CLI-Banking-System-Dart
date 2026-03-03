import 'package:cli/bank_class.dart';
import 'package:cli/functions.dart';
import 'dart:io';

void main() {
  var isRunning = true;

  var person1 = Person("Patrik", BankAccount("Patrik"));
  var person2 = Person("Nico", BankAccount("Nico"));

  final persons = [person1, person2];

  var activePerson = person1;

  while (isRunning) {
    final option = getChoice();

    print("Aktuelles Account: ${activePerson.name}");
    print("Dein Bargeldbetrag: ${activePerson.cash}");

    switch (option) {
      case "1":
        print("Dein Kontostand beträgt: ${activePerson.account.bankBalance}");
        break;

      case "2":
        try {
          final amount = readDouble();

          if (amount > activePerson.cash) {
            print("Fehler: Nicht genug Geld zum einzahlen");
            break;
          }

          if (activePerson.account.deposit(amount)) {
            activePerson.cash -= amount;
            print("Einzahlung erfolgreich");
          } else {
            print("Einzahlung fehlgeschlagen.");
          }
        } catch (e) {
          print(e);
        }
        break;

      case "3":
        try {
          final amount = readDouble();
          if (activePerson.account.withdraw(amount)) {
            activePerson.cash += amount;
            print("Abhebung erfolgreich.");
          } else {
            print("Abhebung fehlgeschlagen.");
          }
        } catch (e) {
          print(e);
        }
        break;

      case "4":
        if (activePerson.account.transactions.isEmpty) {
          print("Keine Transaktionen vorhanden.");
        } else {
          for (var t in activePerson.account.transactions) {
            print(t);
          }
        }
        break;

      case "5":
        try {
          final contacts = persons
              .map((e) => e.name)
              .where((name) => name != activePerson.name)
              .toList();

          print("Kontakte: $contacts");
          print("Zielperson eingeben:");
          final targetName = stdin.readLineSync();

          final target = persons.firstWhere(
            (p) => p.name == targetName,
            orElse: () => throw FormatException("Person nicht gefunden"),
          );

          final amount = readDouble();

          if (activePerson.account.transfer(target.account, amount)) {
            print("Transfer erfolgreich");
          } else {
            print("Transfer fehlgeschlagen");
          }
        } catch (e) {
          print(e);
        }
        break;

      case "6":
        print("Account wechseln zu:");
        final name = stdin.readLineSync();

        final found = persons.where((p) => p.name == name);

        if (found.isNotEmpty) {
          activePerson = found.first;
        } else {
          print("Person nicht gefunden.");
        }
        break;

      case "7":
        isRunning = false;
        break;

      default:
        print("Ungültige Auswahl.");
    }

    print("");
  }
}
