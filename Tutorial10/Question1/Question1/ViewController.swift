//
//  ViewController.swift
//  Question1
//
//  Created by Cooper Peek on 15/10/2025.
//

import UIKit

class ViewController: UIViewController {

    // declaring global class objects
    let filemgr = FileManager.default
    var currentPath: String = ""
    
    // declare UI objects
    @IBOutlet weak var editText: UITextField!
    @IBOutlet weak var btnOpen: UIButton!
    @IBOutlet weak var btnSave: UIButton!
    @IBOutlet weak var textResponse: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // on start-up
        // try to change to document directory
        let dirPaths = NSSearchPathForDirectoriesInDomains(.documentDirectory, .userDomainMask, true)
        let docsDir = dirPaths[0]
        
        // if it doesn't exist - create it
        if !filemgr.changeCurrentDirectoryPath(docsDir) {
            makeDocsDirectory()
        }
        
        // then try again
        let docPaths = NSSearchPathForDirectoriesInDomains(.documentDirectory, .userDomainMask, true)
        let docPath = docPaths[0]
        
        if filemgr.changeCurrentDirectoryPath(docsDir) {
            // access the APPS current working directory on startup
            currentPath = filemgr.currentDirectoryPath
            currentPath.append("text.txt")
            print("THE CWD: \"\(currentPath)\"")
        }
        else {
            exit(1)
        }
    }

    @IBAction func writeToFile(_ sender: Any) {

        do {
            _ = try
            editText.text!.write(toFile: currentPath, atomically: true, encoding: String.Encoding.utf8)
            textResponse.text = ("Save to file sucessfully")
        } catch {
            print("Error when saving to \"\(currentPath)\"")
        }
    }
    
    
    @IBAction func readFromFile(_ sender: Any) {

        do {
            let fileContents = try String(contentsOfFile: currentPath, encoding: String.Encoding.utf8)
            editText.text = fileContents
        } catch {
            textResponse.text = ("Error when reading file")
        }
    }
    
    func makeDocsDirectory() {
        
        let documentsPath1 = NSURL(fileURLWithPath:
                                    NSSearchPathForDirectoriesInDomains(
                                        .documentDirectory, .userDomainMask, true)[0])
        let logsPath = documentsPath1.appendingPathComponent("data")
        print(logsPath!)
        
        do {
         try FileManager.default.createDirectory(atPath:logsPath!.path, withIntermediateDirectories: true, attributes: nil)
        }
        catch let error as NSError {
         print("Unable to create directory \(error.debugDescription)")
        }
    }
}

