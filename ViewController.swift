//
//  ViewController.swift
//  FactoryDesignPattern
//
//  Created by Karthik Solleti on 27/03/26.
//

import UIKit

class ViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        
        let carFactory: VehicleFactory = CarFactory()
        
        let car = carFactory.createVehicle()
        car.drive()

    }


}

