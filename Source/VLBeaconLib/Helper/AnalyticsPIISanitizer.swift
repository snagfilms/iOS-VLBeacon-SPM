//
//  AnalyticsPIISanitizer.swift
//  VLBeaconLib
//
//  Drops sensitive PII from user beacon event dictionaries immediately before submit.
//
// Created by Shubham Sharma on 18/12/26.
//

import Foundation

enum AnalyticsPIISanitizer {

    /// Stored lowercase for case-insensitive matching against payload keys.
    static let blockedKeys: Set<String> = [
        "email",
        "phonenumber",
        "phoneno",
        "mobilenumber",
        "otp",
        "dob",
        "dateofbirth",
        "previousemail",
        "newemail",
        "previousnumber",
        "newnumber"
    ]

    static func sanitize(_ dictionary: [String: Any]?) -> [String: Any]? {
        guard var dictionary else { return nil }
        dictionary = removeBlockedKeys(from: dictionary)
        if let additional = dictionary["additionalData"] as? [String: Any] {
            dictionary["additionalData"] = removeBlockedKeys(from: additional)
        } else if let additional = dictionary["additionalData"] as? [String: String] {
            dictionary["additionalData"] = removeBlockedKeys(from: additional)
        }
        return dictionary
    }

    private static func removeBlockedKeys(from dictionary: [String: Any]) -> [String: Any] {
        dictionary.filter { !blockedKeys.contains($0.key.lowercased()) }
    }

    private static func removeBlockedKeys(from dictionary: [String: String]) -> [String: String] {
        dictionary.filter { !blockedKeys.contains($0.key.lowercased()) }
    }
}
