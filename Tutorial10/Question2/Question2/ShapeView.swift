//
//  ShapeView.swift
//  Question2
//
//  Created by Cooper Peek on 15/10/2025.
//

import UIKit

class ShapeView: UIView {
    
    var currentShapeType: Int = 0
    init(frame: CGRect, shape: Int) {
        super.init(frame: frame)
        self.currentShapeType = shape
        // shapeType was passed by ViewController File
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func draw(_ rect: CGRect) {
        switch currentShapeType {
        case 0: drawRectangleHor()
        case 1: drawRectangleVert()
        case 3: drawCircleCyan()
        case 4: drawCirclePink()
        case 5: drawHorizontal()
        default: drawCircleCyan()
        }
    }
    
    func drawRectangleHor() {
        let context = UIGraphicsGetCurrentContext()
        context?.setLineWidth(4.0)
        
        // set stroke colour with a pre-defined one
        context?.setStrokeColor(UIColor.black.cgColor)
        let rectangle = CGRect(x: 100,y: 100,width: 200,height: 100)
        context?.addRect(rectangle)
        context?.strokePath()
    }
    
    func drawRectangleVert() {
        let context = UIGraphicsGetCurrentContext()
        context?.setLineWidth(4.0)
        
        // set stroke colour with a pre-defined one
        context?.setStrokeColor(UIColor.black.cgColor)
        let rectangle = CGRect(x: 100,y: 100,width: 200,height: 100)
        context?.addRect(rectangle)
        context?.strokePath()
    }
    
    func drawCircleCyan() {
        let context = UIGraphicsGetCurrentContext()
        //set fill colour
       context?.setFillColor(UIColor.cyan.cgColor)
        let rectangle = CGRect(x: 10,y: 30,width: 120,height: 120)
        context?.fillEllipse(in: rectangle)
      
        context?.strokePath()
    }
    
    func drawCirclePink() {
        let context = UIGraphicsGetCurrentContext()
        //set fill colour
       context?.setFillColor(UIColor.systemPink.cgColor)
        let rectangle = CGRect(x: 100,y: 30,width: 120,height: 120)
        context?.fillEllipse(in: rectangle)
      
        context?.strokePath()
    }
    
    func drawHorizontal() {
        let context = UIGraphicsGetCurrentContext()
        context?.setLineWidth(5.0) // set the stroke weight
        // set the colour of the stroke via RGB and Transaprency
        let colorSpace = CGColorSpaceCreateDeviceRGB()
        let components: [CGFloat] = [1.0, 0.0, 0.0, 1.0]
        let color = CGColor(colorSpace: colorSpace, components: components)!
        context?.setStrokeColor(color)
        context?.move(to: CGPoint(x: 20, y: 20))
        context?.addLine(to: CGPoint(x: 20, y: 100))
        //context?.addLine(to: CGPoint(x: 100, y: 25))
        context?.strokePath()
    }
}
    
