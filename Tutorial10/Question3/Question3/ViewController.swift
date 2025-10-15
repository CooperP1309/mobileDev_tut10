//
//  ViewController.swift
//  Question3
//
//  Created by Cooper Peek on 15/10/2025.
//

import UIKit
import MapKit
import CoreLocation

class ViewController: UIViewController {

    // delcare UI objects
    @IBOutlet weak var map: MKMapView!
    @IBOutlet weak var editAddress: UITextField!
    @IBOutlet weak var btnGo: UIButton!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        print("running")
    }

    
    @IBAction func pressGo(_ sender: Any) {
        
        geocodeAddressUsingMapKit(editAddress.text!) { coord in
            print("Coordinates: ", coord!)
            self.zoomAndMarkCoordinates(coordinateObject: coord!)
        }
    }
    
    func geocodeAddressUsingMapKit(_ address: String, completion: @escaping (CLLocationCoordinate2D?) -> Void) {
        let request = MKLocalSearch.Request()
        request.naturalLanguageQuery = address
        // Optionally restrict with region: request.region = mapView.region

        let search = MKLocalSearch(request: request)
        search.start { response, error in
            if let coordinate = response?.mapItems.first?.placemark.coordinate {
                completion(coordinate)
            } else {
                print("MapKit search error:", error?.localizedDescription ?? "none")
                completion(nil)
            }
        }
    }
    
    func zoomAndMarkCoordinates(coordinateObject: CLLocationCoordinate2D) {
       
        // declaring reigon with coordinates
        let region = MKCoordinateRegion(center: coordinateObject, latitudinalMeters: 2000,longitudinalMeters: 2000)
        
        // specifying zoom parameters
        map.setCameraBoundary(MKMapView.CameraBoundary(coordinateRegion: region), animated: true)
        let zoomRange = MKMapView.CameraZoomRange(maxCenterCoordinateDistance: 10000)
        
        // zooming in on coordinates
        map.setCameraZoomRange(zoomRange, animated: true)
        
        // using coordinates to put marker down
        // delcare an annotation object...
        let annotation = MKPointAnnotation()
        
        // set assign values to the properites of the annotation object
        annotation.coordinate = coordinateObject
        annotation.title = "Your address!"
        
        // actually adding to map
        map.addAnnotation(annotation)
    }
}

