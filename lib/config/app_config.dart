/// App-wide configuration constants.
///
/// The Google Apps Script Web App URL and shared secret token will be
/// filled in during Phase 4 (Google Sheet integration). Left blank for now
/// since Phase 1 has no networking.
class AppConfig {
  static const String appName = 'Spend Tracker';
  static const String currencySymbol = '₹';

  // Filled in during Phase 4.
  static const String appsScriptUrl = '';
  static const String apiSecret = '';
}
