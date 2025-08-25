//
//  DetailViewController.swift
//  TechTest25082025
//
//  Created by SGO-ARHAN on 25/08/25.
//

import UIKit

class DetailViewController: UIViewController {

    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var bodyLabel: UILabel!
    
    var post: Post?
    
    override func viewDidLoad() {
        super.viewDidLoad()

        titleLabel.text = post?.title
        bodyLabel.text = post?.body
    }

}
