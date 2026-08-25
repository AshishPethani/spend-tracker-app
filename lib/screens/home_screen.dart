import 'package:flutter/material.dart';
import '../config/app_config.dart';
import '../models/expense.dart';
import '../widgets/expense_card.dart';

/// Home screen: today's total, recent expenses, add-expense entry point.
///
/// Phase 1 only — data below is static mock data. Real local storage and
/// navigation to the add-expense flow are wired up in later phases.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  // Mock data for Phase 1 UI only.
  static final List<Expense> _mockExpenses = [
    Expense(id: 'EXP001', date: DateTime.now(), amount: 250, remark: 'Lunch'),
    Expense(id: 'EXP002', date: DateTime.now(), amount: 500, remark: 'Petrol'),
    Expense(id: 'EXP003', date: DateTime.now(), amount: 300, remark: 'Grocery'),
  ];

  double get _todaysTotal =>
      _mockExpenses.fold(0.0, (sum, e) => sum + e.amount);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppConfig.appName),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            tooltip: 'Settings',
            onPressed: () {
              // Wired up in a later phase.
            },
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Today's Spend",
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
              const SizedBox(height: 4),
              Text(
                '${AppConfig.currencySymbol}${_todaysTotal.toStringAsFixed(0)}',
                style: const TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 28),
              const Text(
                'Recent Expenses',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              const Divider(height: 20),
              Expanded(
                child: _mockExpenses.isEmpty
                    ? const Center(
                        child: Text(
                          'No expenses yet.\nTap + Add Expense to get started.',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.grey),
                        ),
                      )
                    : ListView.builder(
                        itemCount: _mockExpenses.length,
                        itemBuilder: (context, index) =>
                            ExpenseCard(expense: _mockExpenses[index]),
                      ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          // Wired up to the amount/remark flow in Phase 2.
        },
        icon: const Icon(Icons.add),
        label: const Text('Add Expense'),
      ),
    );
  }
}
