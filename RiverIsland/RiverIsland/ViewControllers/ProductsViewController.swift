//
//  ProductsViewController.swift
//  RiverIsland
//
//  Created by Zain Ali on 9/10/22.
//

import UIKit
import Alamofire

class ProductsViewController: UIViewController {

    //MARK: - Outlets
    
    @IBOutlet weak var collectionView: UICollectionView!
    
    var gridFlag = true
    
    //MARK: - Properties
    
    let viewModel = ProductsViewModel()
    
    var productList = [ProductModel]()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        getProducts()
    }
    
    //MARK: - Custom functions
    
    func getProducts()
    {
        viewModel.fetchProductList(completion: { products in
            self.productList.append(contentsOf: products)
            self.collectionView.reloadData()
        })
    }
    
    //MARK: - Button actions
    
    @IBAction func backBtnAction()
    {
        self.navigationController?.popViewController(animated: true)
    }
    
    @IBAction func gridBtnAction(_ sender: UIButton)
    {
        if sender.tag == 1001
        {
            gridFlag = true
        }
        else
        {
            gridFlag = false
        }
        collectionView.reloadData()
    }
    
    @IBAction func sortBtnAction(_ sender: UIButton)
    {
        if sender.tag == 1001
        {
            productList = productList.sorted(by: { Int($0.price)! > Int($1.price)! })
        }
        else
        {
            productList = productList.sorted(by: { Int($0.price)! < Int($1.price)! })
        }
        collectionView.reloadData()
    }
}

extension ProductsViewController: UICollectionViewDataSource, UICollectionViewDelegate, UICollectionViewDelegateFlowLayout
{
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumInteritemSpacingForSectionAt section: Int) -> CGFloat {
        return 0
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        return 20
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        
        if gridFlag
        {
            let width = (UIScreen.main.bounds.width/2)
            return CGSize(width: width, height: 300)
        }
        else
        {
            return CGSize(width: UIScreen.main.bounds.width, height: 90)
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return productList.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        var cellName = ""
        
        if gridFlag
        {
            cellName = "GridCell"
        }
        else
        {
            cellName = "ListCell"
        }
        
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: cellName, for: indexPath) as! ProductCell
        let productObj = productList[indexPath.row]
        cell.lblName.text = productObj.name.uppercased()
        cell.lblPrice.text = "£" + productObj.price
        
//        let imgURL = Constants.imagesURL + productObj.productID + "_main"
        print(productObj.imgURL)
//        AF.request(imgURL, method: .get).response{ response in
        AF.request(productObj.imgURL, method: .get).response{ response in
            if let data = response.data
            {
                cell.imgView.image = UIImage(data: data)
            }
        }
        
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        
        let productObj = productList[indexPath.row]
        let cell = collectionView.cellForItem(at: indexPath) as! ProductCell
        
        let productDetailVC = self.storyboard?.instantiateViewController(withIdentifier: "ProductDetailViewController") as! ProductDetailViewController
        productDetailVC.productImg = cell.imgView.image
        productDetailVC.imgURL = productObj.imgURL
        productDetailVC.imagesUrlArray = productObj.allImages
//        let imgURL = Constants.imagesURL + productObj.productID + "_main"
//        productDetailVC.imgURL = imgURL
//        productDetailVC.productObj = productObj
        self.navigationController?.pushViewController(productDetailVC, animated: true)
    }
}
