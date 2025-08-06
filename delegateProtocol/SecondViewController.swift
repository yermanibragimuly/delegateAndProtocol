//
//  SecondViewController.swift
//  delegateProtocol
//
//  Created by Yerman Ibragimuly on 06.08.2025.
//

import UIKit

protocol SecondViewControllerDelegate: AnyObject {
    func addItem(item: String)
}

class SecondViewController: UIViewController, UIGestureRecognizerDelegate {
    
    @IBOutlet var textField: UITextField!
    
    @IBOutlet var backgroundView: UIView!
    
    weak var delegate: SecondViewControllerDelegate?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        backgroundView.layer.cornerRadius = 20
        
        let tap: UITapGestureRecognizer = UITapGestureRecognizer(target: self, action: #selector(dismissView))
        tap.delegate = self
        
        view.addGestureRecognizer(tap)
    }
    
    func gestureRecognizer(_ gestureRecognizer: UIGestureRecognizer, shouldReceive touch: UITouch) -> Bool {
        if (touch.view?.isDescendant(of: backgroundView))! {
            return false
        } else {
            return true
        }
    }
    
    @objc func dismissView() {
        dismiss(animated: true)
    }
    
    @IBAction func addItemInFirstVC(_ sender: Any) {
        var text = textField.text ?? ""
        delegate?.addItem(item: text)
        dismiss(animated: true)
    }
    
    /*
     // MARK: - Navigation
     
     // In a storyboard-based application, you will often want to do a little preparation before navigation
     override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
     // Get the new view controller using segue.destination.
     // Pass the selected object to the new view controller.
     }
     */
    
}
