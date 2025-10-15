//
//  ViewController.swift
//  Question2
//
//  Created by Cooper Peek on 15/10/2025.
//

import UIKit

class ViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()

        print("Running")
        
        // drawing of base circles
        var currentShapeType = 4
        var myView = ShapeView(frame: CGRect(x: 110, y: 100, width: 280, height: 350), shape: currentShapeType)
        myView.backgroundColor = UIColor.white
        self.view.addSubview(myView)
        
        currentShapeType = 3
        myView = ShapeView(frame: CGRect(x: 50, y: 100, width: 150, height: 150), shape: currentShapeType)
        myView.backgroundColor = UIColor.white
        self.view.addSubview(myView)
        
        // drawing of plus
        currentShapeType = 5
        myView = ShapeView(frame: CGRect(x: 120, y: 160, width: 4, height: 60), shape: currentShapeType)
        myView.backgroundColor = UIColor.white
        self.view.addSubview(myView)
        
        currentShapeType = 5
        myView = ShapeView(frame: CGRect(x: 92, y: 186, width: 60, height: 4), shape: currentShapeType)
        myView.backgroundColor = UIColor.white
        self.view.addSubview(myView)
        
        // drawing of minus
        currentShapeType = 5
        myView = ShapeView(frame: CGRect(x: 240, y: 186, width: 60, height: 6), shape: currentShapeType)
        myView.backgroundColor = UIColor.white
        self.view.addSubview(myView)
        
    }
}

