/// Sync state of an expense record relative to the Google Sheet backend.
enum SyncStatus { pending, syncing, synced, failed }

/// A single expense entry.
///
/// Kept intentionally minimal for the MVP: id, date, time, amount, remark.
/// Fields like location/category are deliberately NOT included yet — they
/// will be added in a later phase if/when needed.
class Expense {
  final String id;
  final DateTime date;
  final double amount;
  final String remark;
  SyncStatus syncStatus;

  Expense({
    required this.id,
    required this.date,
    required this.amount,
    required this.remark,
    this.syncStatus = SyncStatus.pending,
  });

  /// Convenience getters used by the UI.
  String get formattedDate =>
      '${date.day.toString().padLeft(2, '0')}-${date.month.toString().padLeft(2, '0')}-${date.year}';

  String get formattedTime =>
      '${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';

  Map<String, dynamic> toJson() => {
        'id': id,
        'isoDate': date.toIso8601String(),
        'date': formattedDate,
        'time': formattedTime,
        'amount': amount,
        'remark': remark,
        'syncStatus': syncStatus.name,
      };

  factory Expense.fromJson(Map<String, dynamic> json) => Expense(
        id: json['id'] as String,
        date: DateTime.parse(json['isoDate'] as String),
        amount: (json['amount'] as num).toDouble(),
        remark: json['remark'] as String? ?? '',
        syncStatus: SyncStatus.values.firstWhere(
          (s) => s.name == json['syncStatus'],
          orElse: () => SyncStatus.pending,
        ),
      );
}
