//
//  ViewController.swift
//  delegateProtocol
//
//  Created by Yerman Ibragimuly on 06.08.2025.
//

import UIKit

class ViewController: UIViewController, UITableViewDataSource, SecondViewControllerDelegate {
    
    @IBOutlet var tableView: UITableView!
    
    var arrayForTableView: [String] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.dataSource = self
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return arrayForTableView.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = UITableViewCell(style: .default, reuseIdentifier: "Cell")
        cell.textLabel?.text = arrayForTableView[indexPath.row]
        return cell
        
    }
    
    func addItem(item: String) {
        arrayForTableView.append(item)
        tableView.reloadData()
    }
    
    @IBAction func addItem(_ sender: Any) {
        let vc = storyboard?.instantiateViewController(identifier: "SecondViewController") as! SecondViewController
        vc.modalPresentationStyle = .overCurrentContext
        present(vc, animated: true)
        vc.delegate = self
    }
    
    
    
    
}

