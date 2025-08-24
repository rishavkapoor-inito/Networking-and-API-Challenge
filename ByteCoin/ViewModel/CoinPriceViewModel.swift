//
//  CoinPriceViewModel.swift
//  ByteCoin
//
//  Created by User on 24/08/25.
//  Copyright © 2025 The App Brewery. All rights reserved.
//

import Foundation


final class CoinPriceViewModel: ObservableObject, CoinManagerDelegate {
    @Published var priceText: String = "--"
    @Published var selectedCurrency: String = "USD"
    @Published var isLoading: Bool = false
    @Published var alertMessage: String? = nil
    
    var coinManager = CoinManager()
    
    init() {
        coinManager.delegate = self
    }
    
    func fetch() {
        isLoading = true
        coinManager.getCoinPrice(for: selectedCurrency)
    }
    
    
    func didUpdatePrice(price: String, currency: String) {
        DispatchQueue.main.async {
            self.priceText = price
            self.selectedCurrency = currency
            self.isLoading = false
        }
    }
    
    func didFailWithError(_ error: Error) {
        DispatchQueue.main.async {
            self.alertMessage = error.localizedDescription
            self.isLoading = false
        }
    }
}
