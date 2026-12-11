//
//  UIViewController+Keyboard.swift
//  Utils-iOS
//
//  Created by IgniteCoders on 02/12/25.
//

import Foundation
import UIKit

extension UIViewController {
    
    public func unregisterForKeyboardNotifications() {
        NotificationCenter.default.removeObserver(self, name: UIResponder.keyboardWillShowNotification, object: nil)
        NotificationCenter.default.removeObserver(self, name: UIResponder.keyboardWillHideNotification, object: nil)
    }
    
    public func registerForKeyboardNotifications() {
        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillShow(_:)), name: UIResponder.keyboardWillShowNotification, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillHide(_:)), name: UIResponder.keyboardWillHideNotification, object: nil)
    }

    @objc open func keyboardWillShow(_ notification: Notification) { }

    @objc open func keyboardWillHide(_ notification: Notification) { }
}
