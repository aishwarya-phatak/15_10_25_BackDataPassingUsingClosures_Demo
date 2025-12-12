//
//  SecondViewController.swift
//  15_10_25_BackDataPassingUsingClosures_Demo
//
//  Created by Vishal Jagtap on 12/12/25.
//

import UIKit

class SecondViewController: UIViewController {
    
    @IBOutlet weak var usernameTextField: UITextField!
    @IBOutlet weak var btnBack: UIButton!
    
    var backDataPass : ((String)->Void)?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        navigationItem.hidesBackButton = true
    }
    
    @IBAction func btnBackClicked(_ sender: Any) {
        guard let extractedUsername = self.usernameTextField.text else {
            return
        }
        backDataPass!(extractedUsername)
        self.navigationController?.popViewController(animated: true)
    }
    
}
