//
//  UploadViewController.swift
//  InstaCloneFireB
//
//  Created by Burak Kaymak on 3.09.2025.
//

import UIKit
import Firebase
import FirebaseStorage

class UploadViewController: UIViewController , UINavigationControllerDelegate, UIImagePickerControllerDelegate{
    
    
    @IBOutlet weak var selectimageView: UIImageView!
    @IBOutlet weak var commentText: UITextField!
    @IBOutlet weak var postButton: UIButton!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        postButton.isEnabled = false

        selectimageView.isUserInteractionEnabled = true
        let imageRecognizer = UITapGestureRecognizer(target: self, action: #selector(selectImage))
        selectimageView.addGestureRecognizer(imageRecognizer)
    }
    
    
    @IBAction func postButtonClicked(_ sender: Any) {
        
        let storage = Storage.storage()
        let storageReference = storage.reference() // referansı kullanarak hangi klasörle çalışacağımı belirtiyorum.
        let mediaFolder = storageReference.child("media") // media klasörünü referans veriyorum.
        
        if let data = selectimageView.image?.jpegData(compressionQuality: 0.5){
            
            let uuid = UUID().uuidString
            
            let imageReference = mediaFolder.child("\(uuid).jpg")
            imageReference.putData(data, metadata: nil) { metadata, error in
                
                if error != nil 
                {
                    let alert = UIAlertController(title: "Error!", message: error?.localizedDescription ?? "Error", preferredStyle: UIAlertController.Style.alert)
                    let okButton = UIAlertAction(title: "OK", style: UIAlertAction.Style.cancel)
                    alert.addAction(okButton)
                    self.present(alert, animated: true)
                    
                }
                
                else
                {
                    
                    imageReference.downloadURL { url, error in
                        
                        if error == nil 
                        {
                            let imageUrl = url?.absoluteString
                            
                            //Database
                            
                            let firestoreDatabase = Firestore.firestore()
                            var firestoreReference : DocumentReference?
                            
                            let firestorePost = ["imageUrl" : imageUrl!, "postedBy" : Auth.auth().currentUser!.email!, "postComment" : self.commentText.text!, "date" : FieldValue.serverTimestamp(), "likes" : 0] as [String : Any]
                            firestoreReference = firestoreDatabase.collection("Posts").addDocument(data: firestorePost, completion: { error in
                                
                                if error != nil {
                                    let alert = UIAlertController(title: "Error!", message: error?.localizedDescription ?? "Error", preferredStyle: UIAlertController.Style.alert)
                                    let okButton = UIAlertAction(title: "OK", style: UIAlertAction.Style.cancel)
                                    alert.addAction(okButton)
                                    self.present(alert, animated: true)
                                    
                                }
                                
                                else
                                {
                                    self.selectimageView.image = UIImage(named: "selectimage")
                                    self.commentText.text = ""
                                    self.postButton.isEnabled = false
                                    
                                    self.tabBarController?.selectedIndex = 0
                                }
                            })
                            
                            
                        }
                    }
                }
                
            }
            
            
        }
        
    }
    
    @objc func selectImage() {
        
        let picker = UIImagePickerController()
        picker.delegate = self
        picker.sourceType = .photoLibrary
        picker.allowsEditing = true
        present(picker, animated: true)

    }
    
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        
        selectimageView.image = info[.originalImage] as? UIImage
        postButton.isEnabled = true
        self.dismiss(animated: true)
    }
    

    

}
