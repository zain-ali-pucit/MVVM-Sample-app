//
//  ViewController.swift
//  RiverIsland
//
//  Created by Zain Ali on 9/10/22.
//

import UIKit

class MenuViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }
    
    //MARK: - Button actions
    
    @IBAction func productsBtnAction()
    {
        let productsVC = self.storyboard?.instantiateViewController(withIdentifier: "ProductsViewController") as! ProductsViewController
        self.navigationController?.pushViewController(productsVC, animated: true)
    }
}

