//
//  SettingsViewController.swift
//  CSC308Hw7
//
//  Created by Wheeler, Kameron L. on 4/27/25.
//

import UIKit

class SettingsViewController: UIViewController, UIPickerViewDelegate, UIPickerViewDataSource{
    var sexSelection = 0 //0 for female, 1 for male
    var weight = 55.0 //weight in Kg
    var age = 20 //Age
    var height = 165.0 //height in Cm
    var baseBMR = 0.0
    
    @IBOutlet var textFields: [UITextField]!
    
    @IBAction func dismissKeyboard(_ sender: UIButton) {
        self.view.endEditing(true)
    }
    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        return 1
    }
    

    let pickerOptions = ["Female", "Male"]
    
    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        return 2
    }
    
    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        return pickerOptions[row]
    }
    
    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        sexSelection = row //save row for calculations
        
        
    }
    
    @IBAction func saveNewWeight(_ sender: UITextField) {
        weight = Double(sender.text!) ?? 0.0
        baseBMR = BMRCalculation()
        }
       
    @IBAction func saveNewAge(_ sender: UITextField) {
        age = Int(sender.text!) ?? 0
        baseBMR = BMRCalculation()
        }
    
    @IBAction func saveNewHeight(_ sender: UITextField) {

        height = Double(sender.text!) ?? 0.0
        baseBMR = BMRCalculation()
    }
    
    func BMRCalculation() -> Double{
        var temp = weight * 10
        temp += Double(age * 5)
        temp += height * 6.25
        
        if sexSelection == 0{
            temp -= 161
        }
        else{
            temp += 5
        }
        
        return temp
    }

    
    
    @IBOutlet weak var sexPicker: UIPickerView!
    override func viewDidLoad() {
        super.viewDidLoad()
        sexPicker.delegate = self
        sexPicker.dataSource = self
        
        textFields[0].text = String(weight)
        textFields[1].text = String(age)
        textFields[2].text = String(height)
        
        
        baseBMR = BMRCalculation()
        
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
