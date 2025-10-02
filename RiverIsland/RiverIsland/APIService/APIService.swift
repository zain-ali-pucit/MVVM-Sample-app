//
//  APIService.swift
//  RiverIsland
//
//  Created by Zain Ali on 9/10/22.
//


import Foundation
import Alamofire

class APIService {
    
    static let shared = APIService()
    
    func fetchProductsList(completion: @escaping (RootModel) -> Void)
    {
        let url = URL(string: Constants.BASE_URL + Constants.getProductsAPI)
        
        AF.request(url!).responseJSON { response in
            if let data = response.data
            {   
                do
                {
                    let jsonResult = try JSONDecoder().decode(RootModel.self, from: data)
                    completion(jsonResult)
                }
                catch
                {
                    print("Exception")
                }
            }
        }
    }
}
