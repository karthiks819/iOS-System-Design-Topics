//
//  Factory.swift
//  FactoryDesignPattern
//
//  Created by Karthik Solleti on 27/03/26.
//

import UIKit


//UI Components


protocol CustomButton {
    func createButton() -> UIButton
}


final class RoundedButton: CustomButton {
    func createButton() -> UIButton {
        let button = UIButton()
        button.layer.cornerRadius = 10
        return button
    }
}

final class FlatButton: CustomButton {
    func createButton() -> UIButton {
        let button = UIButton()
        return button
    }
}

enum ButtonType {
    case rounded
    case flat
}

final class ButtonFactory {
    static func createButtonFromFactory(type: ButtonType) -> UIButton {
        switch type {
        case .rounded:
            return RoundedButton().createButton()
        case .flat:
            return FlatButton().createButton()
        }
    }
}


