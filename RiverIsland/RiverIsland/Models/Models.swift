//
//  Models.swift
//  RiverIsland
//
//  Created by Zain Ali on 9/10/22.
//

import UIKit

struct RootModel: Codable {
    var products: [ProductModel]
    
    enum CodingKeys: String, CodingKey {
        case products = "Products"
    }
}

struct ProductModel: Codable {
    var productID: String
    var name: String
    var price: String
    var imgURL: String
    var allImages: [String]
    
    enum CodingKeys: String, CodingKey {
        case productID = "prodid"
        case name = "name"
        case price = "cost"
        case imgURL = "altImage"
        case allImages = "allImages"
    }
}


