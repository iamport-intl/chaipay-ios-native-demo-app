//
//  Constants.swift
//  ShoppingApp
//
//  Created by Sireesha Neelapu on 06/09/21.
//

import Foundation

var APPTHEMECOLOR = "FF2A2A"

// PortOne keys are read from ShoppingApp/Secrets.plist, which is gitignored.
// Copy ShoppingApp/Secrets.example.plist to ShoppingApp/Secrets.plist and fill in your own keys.
enum Secrets {
    static var clientKey: String { value(for: "PORTONE_CLIENT_KEY") }
    static var secretKey: String { value(for: "PORTONE_SECRET_KEY") }

    private static func value(for key: String) -> String {
        guard let url = Bundle.main.url(forResource: "Secrets", withExtension: "plist"),
              let values = NSDictionary(contentsOf: url),
              let value = values[key] as? String, !value.isEmpty, !value.hasPrefix("YOUR_") else {
            fatalError("Missing \(key) in ShoppingApp/Secrets.plist. Copy Secrets.example.plist to Secrets.plist and fill it in.")
        }
        return value
    }
}
