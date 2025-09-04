//
//  FeedCell.swift
//  InstaCloneFireB
//
//  Created by Burak Kaymak on 3.09.2025.
//

import UIKit
import Firebase

class FeedCell: UITableViewCell {
    
    
    @IBOutlet weak var userEmailLabel: UILabel!
    @IBOutlet weak var commentLabel: UILabel!
    @IBOutlet weak var likeLabel: UILabel!
    @IBOutlet weak var userimageView: UIImageView!
    @IBOutlet weak var documentIDLabel: UILabel!
    var likeClickedCount = 2
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    
    @IBAction func likeButtonClicked(_ sender: Any) {
        
        likeClickedCount += 1
        
        let firestoreDatabase = Firestore.firestore()
        
        if Auth.auth().currentUser?.email == userEmailLabel.text! 
        {
            print("you can't like your post.")
        }
        
        else
        {
            if let likeCount = Int(likeLabel.text!) {
                
                var likeStore: Dictionary<String, Any> = [:]
                
                if likeClickedCount % 2 != 0
                {
                    likeStore["likes"] = likeCount + 1
                }
                
                else
                {
                    likeStore["likes"] = likeCount - 1
                    
                }
                
                firestoreDatabase.collection("Posts").document(documentIDLabel.text!).setData(likeStore, merge: true)
                
                
            }
        }
        
        
        
        
        
    }
    
}
