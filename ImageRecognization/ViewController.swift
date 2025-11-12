//
//  ViewController.swift
//  ImageRecognization
//
//  Created by Apple on 12/11/25.
//

import UIKit
import Vision
import CoreML

class ViewController: UIViewController, UIImagePickerControllerDelegate, UINavigationControllerDelegate {
    
    @IBOutlet weak var Imageview: UIImageView!
    
    @IBAction func CameraButtonPressed(_ sender: UIBarButtonItem) {
        present(imagepicker, animated: true)
    }
    
    
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        if let userpickedimage = info[.originalImage] as? UIImage {
            Imageview.image = userpickedimage
            
            guard let ciimage = CIImage(image: userpickedimage) else {
                fatalError("error in converting image as a UIImage")
            }
            
            detect(image : ciimage)
        }
        
          imagepicker.dismiss(animated: true)
        
    }
    
    func detect(image : CIImage) {
        guard let model = try? VNCoreMLModel(for: Inceptionv3().model) else {
            fatalError("error in using the model")
        }
        
        let request = VNCoreMLRequest(model: model) { (request, error) in
            guard  let results = request.results as? [VNClassificationObservation] else {
                fatalError("there is an issue while processing the request")
            }
            if   let topresult = results.first {
                print(topresult.identifier)
                self.navigationItem.title = topresult.identifier.capitalized
            }
        
             
            
        }
        let handler = VNImageRequestHandler(ciImage: image)
        
        do {
            try handler.perform([request])
        }
        catch {
            print(error)
        }
    }
    
    let imagepicker  = UIImagePickerController()
    override func viewDidLoad() {
        super.viewDidLoad()
        imagepicker.delegate = self
        imagepicker.sourceType = .photoLibrary
        imagepicker.allowsEditing = false
    }


}

