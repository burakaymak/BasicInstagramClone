//
//  ViewController.swift
//  InstaCloneFireB
//
//  Created by Burak Kaymak on 3.09.2025.
//

import UIKit
import Firebase

class ViewController: UIViewController {
    
    
    @IBOutlet weak var emailText: UITextField!
    @IBOutlet weak var passwordText: UITextField!
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }
    
    
    @IBAction func signInClicked(_ sender: Any) {
        
        if emailText.text == "" || passwordText.text == "" 
        {
            
            makeAlert(titleInput: "Warning", messageInput: "Email / password can't be empty!")
        }
        
        else
        {
            Auth.auth().signIn(withEmail: emailText.text!, password: passwordText.text!) { authdata, error in
                 
                if error != nil 
                {
                    self.makeAlert(titleInput: "Error!", messageInput:  error?.localizedDescription ?? "Error")
                    
                }
                
                else
                {
                    self.performSegue(withIdentifier: "toFeedVC", sender: nil)
                }
            }
        }
        
        
        
    }
    
    
    @IBAction func signUpClicked(_ sender: Any) {
        
        if emailText.text == "" || passwordText.text == "" {
            
            makeAlert(titleInput: "Warning", messageInput: "Email / password can't be empty!")
        }
        
        else{
            
            Auth.auth().createUser(withEmail: emailText.text!, password: passwordText.text!) { authdata, error in
                
                if error != nil 
                {
                    self.makeAlert(titleInput: "Error!", messageInput: error?.localizedDescription ?? "Error")
                }
                
                else
                {
                    self.performSegue(withIdentifier: "toFeedVC", sender: nil)
                }
                
            }
        }
        
        
    }
    
    func makeAlert(titleInput : String , messageInput : String){
        let alert = UIAlertController(title: titleInput, message: messageInput, preferredStyle: UIAlertController.Style.alert)
        let okButton = UIAlertAction(title: "OK", style: UIAlertAction.Style.cancel)
        alert.addAction(okButton)
        self.present(alert, animated: true)
    }
    
    

}

