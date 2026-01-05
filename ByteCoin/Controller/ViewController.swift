//
//  ViewController.swift
//  ByteCoin
//
//  Created by Angela Yu on 11/09/2019.
//  Copyright © 2019 The App Brewery. All rights reserved.
//

import UIKit

class ViewController: UIViewController {
    
    var coinManager = CoinManager()
    
    private let titleLabel:UILabel = {
        let label = UILabel()
        label.textColor = .white
        label.text = "ByteCoin"
        label.font = .systemFont(ofSize: 20, weight: .bold)
        label.textAlignment = .center
        label.numberOfLines = 0
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    lazy var coinImageView: UIImageView = {
        let iv = UIImageView()
        iv.image = UIImage(systemName: "bitcoinsign.circle.fill")
        iv.tintColor = .white
        iv.translatesAutoresizingMaskIntoConstraints = false
        iv.contentMode = .scaleAspectFit
        return iv
    }()
    
    lazy var priceLabel: UILabel = {
        let label = UILabel()
        label.text = ".... SLCT"
        label.font = .systemFont(ofSize: 16, weight: .semibold)
        label.textColor = .white
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    lazy var priceStackView: UIStackView = {
        let stack = UIStackView(arrangedSubviews: [coinImageView, priceLabel])
        stack.axis = .horizontal
        stack.spacing = 8
        stack.alignment = .center
        stack.translatesAutoresizingMaskIntoConstraints = false
        return stack
    }()
    
    lazy var priceContainerView: UIView = {
        let view = UIView()
        view.backgroundColor = UIColor.systemTeal.withAlphaComponent(0.7)
        view.layer.cornerRadius = 25
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    lazy var currencyPicker: UIPickerView = {
        let picker = UIPickerView()
        picker.dataSource = self
        picker.delegate = self
        picker.translatesAutoresizingMaskIntoConstraints = false
        return picker
    }()

    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBlue
        coinManager.delegate = self

        view.addSubview(titleLabel)
        view.addSubview(priceContainerView)
        view.addSubview(currencyPicker)

        priceContainerView.addSubview(priceStackView)

        setupConstraints()
    }
    
    func setupConstraints() {
        NSLayoutConstraint.activate([

            titleLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 40),
            titleLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),

            priceContainerView.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 24),
            priceContainerView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            priceContainerView.heightAnchor.constraint(equalToConstant: 50),
            priceContainerView.widthAnchor.constraint(greaterThanOrEqualToConstant: 140),

            priceStackView.leadingAnchor.constraint(equalTo: priceContainerView.leadingAnchor, constant: 16),
            priceStackView.trailingAnchor.constraint(equalTo: priceContainerView.trailingAnchor, constant: -16),
            priceStackView.centerYAnchor.constraint(equalTo: priceContainerView.centerYAnchor),

            coinImageView.widthAnchor.constraint(equalToConstant: 30),
            coinImageView.heightAnchor.constraint(equalToConstant: 30),
            
            currencyPicker.topAnchor.constraint(equalTo: priceStackView.bottomAnchor, constant: 100),
            currencyPicker.centerXAnchor.constraint(equalTo: view.centerXAnchor)
            
        ])
    }



}

extension ViewController: UIPickerViewDataSource, UIPickerViewDelegate {
    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        return 1
    }

    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        return coinManager.currencyArray.count
    }

    func pickerView(_ pickerView: UIPickerView,
                    viewForRow row: Int,
                    forComponent component: Int,
                    reusing view: UIView?) -> UIView {

        let label = UILabel()
        label.textAlignment = .center
        label.font = .systemFont(ofSize: 18, weight: .medium)

        let isSelected = pickerView.selectedRow(inComponent: component) == row
        label.textColor = isSelected ? .yellow : .white

        label.text = coinManager.currencyArray[row].uppercased()
        return label
    }

    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        pickerView.reloadComponent(component)
        let currency = coinManager.currencyArray[row]
        coinManager.fetchPrice(for: currency)
    }
}

extension ViewController: CoinManagerDelegate {

    func didUpdatePrice(price: Double, currency: String) {
        DispatchQueue.main.async {
            self.priceLabel.text = "\(price) \(currency.uppercased())"
        }
    }

    func didFailWithError(error: Error) {
        print(error)
    }
}



