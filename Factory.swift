//
//  Factory.swift
//  FactoryDesignPattern
//
//  Created by Karthik Solleti on 27/03/26.
//

import Foundation


protocol Vehicle {
    func drive()
}


final class Car: Vehicle {
    func drive() {
        print("Driving a car")
    }
}

final class Truck: Vehicle {
    func drive() {
        print("Driving a truck")
    }
}

    // Creator Protocol
protocol VehicleFactory {
    func createVehicle() -> Vehicle
}

    // Concrete Creators
final class CarFactory: VehicleFactory {
    func createVehicle() -> Vehicle {
        return Car()
    }
}

final class TruckFactory: VehicleFactory {
    func createVehicle() -> Vehicle {
        return Truck()
    }
}


/*
 let carFactory: VehicleFactory = CarFactory()
 
 let car = carFactory.createVehicle()
 car.drive()

 */
