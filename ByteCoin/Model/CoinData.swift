

import Foundation

struct CurrencyInfo: Codable{
    let last: Double
}

typealias CurrencyRates = [String:CurrencyInfo]

