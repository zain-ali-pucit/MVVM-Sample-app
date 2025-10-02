//
//  ProductDetailViewController.swift
//  RiverIsland
//
//  Created by Zain Ali on 9/11/22.
//

import UIKit
import Alamofire

class ProductDetailViewController: UIViewController {

    //MARK: - Outlets
    
//    @IBOutlet weak var imgView: UIImageView!
    
    @IBOutlet weak var imagesView: UIView!
    @IBOutlet weak var imagesCollectionView: UICollectionView!
    
    //MARK: - Properties
//    var productObj: ProductModel?
    var productImg: UIImage!
    var imgURL = ""
    var imagesUrlArray:[String] = [String]()
    
    let screenSize = UIScreen.main.bounds
    
    override func viewDidLoad() {
        print(imagesUrlArray)
//        if productImg != nil
//        {
//            imgView.image = productImg
//        }
//        else
//        {
//            AF.request(imgURL, method: .get).response{ response in
//                if let data = response.data
//                {
//                    self.imgView.image = UIImage(data: data)
//                }
//            }
//        }
    }
    
    //MARK: - Button actions
    
    @IBAction func backBtnAction()
    {
        self.navigationController?.popViewController(animated: true)
    }
}

extension ProductDetailViewController: UICollectionViewDataSource, UICollectionViewDelegateFlowLayout
{
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumInteritemSpacingForSectionAt section: Int) -> CGFloat {
        return 0
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        return 0
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        
        return CGSize(width: screenSize.width, height: collectionView.frame.height)
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return imagesUrlArray.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
     
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "ImageCell", for: indexPath) as! ProductCell
        let imgURL = imagesUrlArray[indexPath.row]
        
        AF.request(imgURL, method: .get).response{ response in
            if let data = response.data
            {
                cell.imgView.image = UIImage(data: data)
            }
        }
        
        return cell
    }
}
