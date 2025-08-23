//
//  HomeViewController.swift
//  ByteCoin
//
//  Created by User on 23/08/25.
//  Copyright © 2025 The App Brewery. All rights reserved.
//

import UIKit
import SwiftUI

class HomeViewController: UIViewController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Do any additional setup after loading the view.
    }
    
    @IBAction func uiKitButtonPressed(_ sender: UIButton) {
        let sb = UIStoryboard(name: "Main", bundle: nil)
        guard let vc = sb.instantiateViewController(withIdentifier: "PriceVC") as? ViewController else { return }
        vc.title = "ByteCoin (UIKit)"
        navigationController?.pushViewController(vc, animated: true)
    }
    
    @IBAction func swiftUIButtonPressed(_ sender: UIButton) {
        let swiftUIView = CoinPriceSwiftUIView()
        let host = UIHostingController(rootView: swiftUIView)
        host.title = "Bytecoin (SwiftUI)"
        navigationController?.pushViewController(host, animated: true)
    }
    
}
