//
//  UIViewController+.swift
//  TeskyApp
//
//  Created by Maria Clara Dias on 23/09/25.
//

import UIKit

extension UIViewController {
    func addGradientBackground() {
        let gradientBackground = CAGradientLayer()
        gradientBackground.frame = view.bounds
        gradientBackground.colors = [
            UIColor.white.cgColor,
            UIColor(named: AssestsConstants.lilac)?.cgColor ?? UIColor.purple.cgColor
        ]
        view.layer.insertSublayer(gradientBackground, at: 0)
    }
}
