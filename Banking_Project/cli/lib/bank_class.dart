class BankAccount {
  final String owner;
  double _bankBalance = 0;
  final List<String> _transactions = [];

  BankAccount(this.owner);

  bool deposit(double amount) {
    if (amount <= 0) {
      return false;
    }

    _bankBalance += amount;
    _transactions.add("Einzahlung: $amount€");
    return true;
  }

  bool withdraw(double amount) {
    if (amount <= 0) {
      return false;
    }

    if (amount > _bankBalance) {
      return false;
    }

    _bankBalance -= amount;
    _transactions.add("Abhebung: $amount€");
    return true;
  }

  List<String> get transactions => List.unmodifiable(_transactions);

  double get bankBalance {
    return _bankBalance;
  }

  bool transfer(BankAccount target, double amount) {
    if (!withdraw(amount)) {
      return false;
    }

    target.deposit(amount);

    _transactions.add("Transfer an ${target.owner}: $amount€");
    target._transactions.add("Transfer von $owner: $amount€");

    return true;
  }
}

class Person {
  final String name;
  double cash = 1000;
  final BankAccount account;

  Person(this.name, this.account, {this.cash = 1000});
}
