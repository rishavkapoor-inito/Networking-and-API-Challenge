

import UIKit

class ViewController: UIViewController {
    
    @IBOutlet weak var bitcoinLabel: UILabel!
    @IBOutlet weak var currencyLabel: UILabel!
    @IBOutlet weak var currencyPicker: UIPickerView!
    
    var coinManager = CoinManager()
    
    private let loaderOverlay = UIView()
    private let spinner = UIActivityIndicatorView(style: .large)
    
    override func viewDidLoad() {
        super.viewDidLoad()
        currencyPicker.dataSource = self
        currencyPicker.delegate = self
        coinManager.delegate = self
        
        setupLoader()
        
    }
    
    private func setupLoader() {
        loaderOverlay.backgroundColor = UIColor.black.withAlphaComponent(0.15)
        loaderOverlay.translatesAutoresizingMaskIntoConstraints = false
        loaderOverlay.isHidden = true
        
        spinner.translatesAutoresizingMaskIntoConstraints = false
        loaderOverlay.addSubview(spinner)
        view.addSubview(loaderOverlay)
        
        NSLayoutConstraint.activate([
            loaderOverlay.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            loaderOverlay.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            loaderOverlay.topAnchor.constraint(equalTo: view.topAnchor),
            loaderOverlay.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            spinner.centerXAnchor.constraint(equalTo: loaderOverlay.centerXAnchor),
            spinner.centerYAnchor.constraint(equalTo: loaderOverlay.centerYAnchor)
        ])
    }
    
    private func showLoader() {
        loaderOverlay.isHidden = false
        spinner.startAnimating()
    }
    
    private func hideLoader() {
        loaderOverlay.isHidden = true
        spinner.stopAnimating()
    }
    
    private func showErrorAlert(message: String) {
        let alert = UIAlertController(title: "Error",
                                      message: message,
                                      preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "Dismiss", style: .default))
        present(alert, animated: true)
    }
    
}

extension ViewController: UIPickerViewDataSource, UIPickerViewDelegate {
    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        return 1
    }
    
    
    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        return coinManager.currencyArray.count
    }
    
    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        return coinManager.currencyArray[row]
    }
    
    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        showLoader()
        coinManager.getCoinPrice(for: coinManager.currencyArray[row])
    }
}


extension ViewController: CoinManagerDelegate {
    func didUpdatePrice(price: String, currency: String){
        DispatchQueue.main.async {
            self.hideLoader()
            self.bitcoinLabel.text = price
            self.currencyLabel.text = currency
        }
    }
    
    func didFailWithError(_ error: Error) {
        DispatchQueue.main.async {
            self.hideLoader()
            self.showErrorAlert(message: error.localizedDescription)
        }
    }
}

