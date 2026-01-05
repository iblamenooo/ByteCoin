//
//  CoinManager.swift
//  ByteCoin
//
//  Created by Angela Yu on 11/09/2019.
//  Copyright © 2019 The App Brewery. All rights reserved.
//

import Foundation

protocol CoinManagerDelegate: AnyObject {
    func didUpdatePrice(price: Double, currency: String)
    func didFailWithError(error: Error)
}

struct CoinManager {

    let baseURL = "https://api.coingecko.com/api/v3/simple/price"

    let currencyArray = [
        "aud", "brl", "cad", "cny", "eur",
        "gbp", "hkd", "idr", "ils", "inr",
        "jpy", "mxn", "nok", "nzd", "pln",
        "ron", "rub", "sek", "sgd", "usd", "zar"
    ]

    weak var delegate: CoinManagerDelegate?

    func fetchPrice(for currency: String) {
        let urlString = "\(baseURL)?ids=bitcoin&vs_currencies=\(currency)"

        guard let url = URL(string: urlString) else { return }

        let task = URLSession.shared.dataTask(with: url) { data, _, error in
            if error != nil  {
                self.delegate?.didFailWithError(error: error!)
                return
            }
            guard let data = data else { return }
            do {
                let decoded = try JSONSerialization.jsonObject(with: data) as? [String: [String: Double]]
                if let price = decoded?["bitcoin"]?[currency] {
                    delegate?.didUpdatePrice(price: price, currency: currency)
                }
            } catch {
                delegate?.didFailWithError(error: error)
            }
        }
        task.resume()
    }
}
