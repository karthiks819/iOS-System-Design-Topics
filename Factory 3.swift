//
//  Factory.swift
//  FactoryDesignPattern
//
//  Created by Karthik Solleti on 27/03/26.
//

import UIKit


//Networking


enum Environment {
    case dev
    case prod
}

protocol APIRequest {
    func request(completion: @escaping (Result<Data, Error>) -> Void)
}

final class DevAPI: APIRequest {
    func request(completion: @escaping (Result<Data, Error>) -> Void) {
        completion(.success(Data()))
    }
}

final class ProdAPI: APIRequest {
    func request(completion: @escaping (Result<Data, Error>) -> Void) {
        completion(.success(Data()))
    }
}

final class NetworkFactory {
    static func getAPI(for environment: Environment) -> APIRequest {
        switch environment {
        case .dev:
            return DevAPI()
        case .prod:
            return ProdAPI()
        }
    }
}
/*
   let api = NetworkFactory.getAPI(for: .dev)
   
   api.request { result in
   switch result {
   case .success(let data):
   print("Got data:", data)
   case .failure(let error):
   print("Error:", error)
   }
   }
   */
