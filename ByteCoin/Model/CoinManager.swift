
import Foundation

protocol CoinManagerDelegate {
    func didUpdatePrice(price: String, currency: String)
    func didFailWithError(_ error: Error)
}

struct CoinManager {
    
    let baseURL = "https://rest.coinapi.io/v1/exchangerate/BTC"
    let apiKey = "YOUR_API_KEY_HERE"
    
    let currencyArray = ["AUD", "BRL","CAD","CNY","EUR","GBP","HKD","INR","JPY","NZD","PLN","RON","RUB","SEK","SGD","USD"]
    
    
    let url = URL(string: "https://blockchain.info/ticker")!
    
    var delegate: CoinManagerDelegate?
    
    func getCoinPrice(for currency: String){
        let session = URLSession(configuration: .default)
        let task = session.dataTask(with: url) { (data, response, error) in
            if let error = error {
                delegate?.didFailWithError(error)
                return
            }
            
            guard let data = data else {
                let err = NSError(domain: "CoinManager",
                                  code: -1,
                                  userInfo: [NSLocalizedDescriptionKey: "No data received"])
                delegate?.didFailWithError(err)
                return
            }
            parseJSON(data, currency)
            
        }
        task.resume()
    }
    
    func parseJSON(_ data: Data, _ currency: String) {
        do {
            let decoder = JSONDecoder()
            let jsonData = try decoder.decode(CurrencyRates.self, from: data)
            
            let priceString: String = String(format: "%.2f", jsonData[currency]?.last ?? 0)
            self.delegate?.didUpdatePrice(price: priceString, currency: currency)
            
        } catch {
            delegate?.didFailWithError(error)
        }
    }
    
}
