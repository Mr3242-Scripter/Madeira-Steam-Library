import Foundation

/// iOS-compatible settings storage for the imported Madeira Steam code.
/// Values are kept in this app's preferences rather than Madeira's full desktop
/// Documents/madeira.cfg, which contains settings for unrelated desktop features.
enum MadeiraConfig {
    private static let prefix = "madeira.config."

    static func get(_ key: String) -> String? {
        UserDefaults.standard.string(forKey: prefix + key)
    }

    static func set(_ key: String, _ value: String?) {
        if let value {
            UserDefaults.standard.set(value, forKey: prefix + key)
        } else {
            UserDefaults.standard.removeObject(forKey: prefix + key)
        }
    }
}
