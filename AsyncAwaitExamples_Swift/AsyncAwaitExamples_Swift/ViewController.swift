//
//  ViewController.swift
//  AsyncAwaitExamples_Swift
//
//  Created by Mantosh Kumar on 09/09/25.
//

import UIKit

class ViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        
        Task {
            let value = await fetchValue()
            print(value)
            
            let message = await getMessageAfterDelay()
            print(message)
        }
        
    }
    
    func fetchValue() async -> Int {
        return 100
    }
    
    func getMessageAfterDelay() async -> String {
        try? await Task.sleep(nanoseconds: 2000_00_0000)
        return "hello bhai, how are you"
    }

    
    
}

