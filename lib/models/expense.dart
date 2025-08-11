import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:uuid/uuid.dart';

// Description: This file defines the Expense model used in the application.
// It contains the properties of an expense such as id, title, amount, and date.
// The id is generated using the uuid package to ensure uniqueness.
// The Expense class is immutable and requires all properties to be provided at instantiation.

const uuid = Uuid();

final dateFormatter = DateFormat.yMd();

enum Category { food, travel, leisure, work }

const categoryIcons = {
  Category.food: Icons.fastfood,
  Category.travel: Icons.flight,
  Category.leisure: Icons.movie,
  Category.work: Icons.work,
};

class Expense {
  final String id;
  final String title;
  final double amount;
  final DateTime date;
  final Category category;

  Expense({
    required this.title,
    required this.amount,
    required this.date,
    required this.category,
  }) : id = uuid.v4();

  // Description: This method formats the date of the expense into a readable string format.
  String get formattedDate {
    return dateFormatter.format(date);
  }
}

// Description: This class is used to group expenses by category.
// It contains a category and a list of expenses belonging to that category.
class ExpenseBucket {
  final Category category;
  final List<Expense> expenses;

  ExpenseBucket({required this.category, required this.expenses});

  // Description: This factory constructor creates an ExpenseBucket for a specific category
  // from a list of all expenses. It filters the expenses based on the category.
  // It returns an ExpenseBucket instance containing the category and the filtered expenses.
  ExpenseBucket.forCategory(List<Expense> allExpenses, this.category)
      : expenses = allExpenses
            .where((expense) => expense.category == category)
            .toList();

  // Description: This method calculates the total amount of expenses in the bucket.
  double get totalExpenses {
    double total = 0.0;
    for (final expense in expenses) {
      total += expense.amount;
    }
    return total;
  }
}
