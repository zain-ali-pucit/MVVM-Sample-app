//
//  ProductsViewModel.swift
//  RiverIsland
//
//  Created by Zain Ali on 9/10/22.
//

import Foundation

class ProductsViewModel: NSObject
{
    var products: [ProductModel]?
    
    func fetchProductList(completion:@escaping ([ProductModel]) -> Void)
    {
        self.products = [ProductModel]()
        
        APIService.shared.fetchProductsList() { result in
            completion(result.products)
        }
    }
}

