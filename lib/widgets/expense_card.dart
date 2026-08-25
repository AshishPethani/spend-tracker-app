import 'package:flutter/material.dart';
import '../models/expense.dart';
import '../config/app_config.dart';

/// A single row in the "Recent Expenses" list.
class ExpenseCard extends StatelessWidget {
  final Expense expense;

  const ExpenseCard({super.key, required this.expense});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          SizedBox(
            width: 90,
            child: Text(
              '${AppConfig.currencySymbol}${expense.amount.toStringAsFixed(0)}',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Expanded(
            child: Text(
              expense.remark.isEmpty ? '(no remark)' : expense.remark,
              style: TextStyle(
                fontSize: 16,
                color: expense.remark.isEmpty ? Colors.grey : Colors.black87,
              ),
            ),
          ),
          Icon(
            expense.syncStatus == SyncStatus.synced
                ? Icons.cloud_done_outlined
                : expense.syncStatus == SyncStatus.failed
                    ? Icons.cloud_off_outlined
                    : Icons.cloud_upload_outlined,
            size: 16,
            color: Colors.grey,
          ),
        ],
      ),
    );
  }
}
