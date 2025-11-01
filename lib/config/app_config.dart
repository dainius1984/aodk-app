/// Configuration helper for managing app settings and credentials
///
/// For production use, consider using flutter_dotenv or flutter_config
class AppConfig {
  // Method 1: Hardcoded (for quick testing only - NOT RECOMMENDED for production)
  static const String supabaseUrl = 'YOUR_SUPABASE_URL';
  static const String supabaseAnonKey = 'YOUR_SUPABASE_ANON_KEY';

  // Method 2: Using environment variables (RECOMMENDED)
  // Uncomment below and use flutter_dotenv package
  // static String get supabaseUrl => dotenv.env['SUPABASE_URL'] ?? '';
  // static String get supabaseAnonKey => dotenv.env['SUPABASE_ANON_KEY'] ?? '';

  // Validate configuration
  static bool isConfigured() {
    return supabaseUrl.isNotEmpty &&
        supabaseAnonKey.isNotEmpty &&
        !supabaseUrl.contains('YOUR_') &&
        !supabaseAnonKey.contains('YOUR_');
  }

  // Get configuration status message
  static String getConfigStatus() {
    if (!isConfigured()) {
      return 'Please configure Supabase credentials in lib/config/app_config.dart';
    }
    return 'Configuration OK';
  }
}