//
//  ViewController.swift
//  15_10_25_BackDataPassingUsingClosures_Demo
//
//  Created by Vishal Jagtap on 12/12/25.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var usernameLabel: UILabel!
    @IBOutlet weak var btnNext: UIButton!
    let reuseIdentifierForSecondViewController = "SecondViewController"
    
    override func viewDidLoad() {
        super.viewDidLoad()
       
    }
    
    @IBAction func btnNextClicked(_ sender: Any) {
        let secondViewController = self.storyboard?.instantiateViewController(withIdentifier: reuseIdentifierForSecondViewController) as! SecondViewController
        
        secondViewController.backDataPass = { username in
            self.usernameLabel.text = username
        }
        
        self.navigationController?.pushViewController(secondViewController, animated: true)
    }
}
