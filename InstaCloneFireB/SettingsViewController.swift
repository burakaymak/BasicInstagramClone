//
//  SettingsViewController.swift
//  InstaCloneFireB
//
//  Created by Burak Kaymak on 3.09.2025.
//

import UIKit
import Firebase

class SettingsViewController: UIViewController {
    
    
    @IBOutlet weak var userEmailLabel: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        userEmailLabel.text! = (Auth.auth().currentUser?.email!)!
        
        

        // Do any additional setup after loading the view.
    }
    
    
    @IBAction func logOutClicked(_ sender: Any) {
        
        do{
            try Auth.auth().signOut()
            self.performSegue(withIdentifier: "toViewController", sender: nil)
        } catch {
            print("error")
        }
        
        
    }
    

   

}
