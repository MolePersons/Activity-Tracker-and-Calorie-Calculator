//
//  ActivitiesLogViewController.swift
//  CSC308Hw7
//
//  Created by Wheeler, Kameron L. on 4/27/25.
//

import UIKit

class ActivitiesLogViewController: UIViewController, UITableViewDataSource, UITableViewDelegate {
    let activityTypes = ["Conditioning Exercise","Dancing","Running","Sports"]
    
    let activities = [
        "Conditioning Exercise": ["Bicycling","Rope Skipping","Pilates","Yoga"],
        "Dancing": ["Ballet","Ballroom Dancing"],
        "Running": ["Marathon Running","Jogging"],
        "Sports": ["Badminton","Basketball","Bowling","Boxing","Fencing"]
    ]
    
    var activityTimes: [IndexPath: String] = [:]
    
    var caloriesBurned = [
        
        "Conditioning Exercise": [0.0,0.0,0.0,0.0],
        "Dancing": [0.0,0.0],
        "Running": [0.0,0.0],
        "Sports": [0.0,0.0,0.0,0.0,0.0]
        ]
    
    
    @IBOutlet weak var activityTableView: UITableView!
    
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return activityTypes.count
    }
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return activities[activityTypes[section]]!.count
    }
    func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String?{
        return activityTypes[section]
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell{
        var cell = tableView.dequeueReusableCell(withIdentifier: "Activity")
        if(cell == nil){
            
            cell = UITableViewCell(style: .value1 , reuseIdentifier: "Activity")
        }
        
        cell!.textLabel!.text = activities[activityTypes[indexPath.section]]![indexPath.row]
        
        if let time = activityTimes[indexPath]{
            cell!.detailTextLabel!.text = time
        }
        else{
            cell!.detailTextLabel!.text = ""
        }
        
        return cell!
    }
    
    
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath){
        
        let alert = UIAlertController(title: activities[activityTypes[indexPath.section]]![indexPath.row], message: "Enter number of hours in decimal", preferredStyle: .alert
        )
        
        let textBox = UITextField()
        textBox.keyboardType = UIKeyboardType.decimalPad
        alert.addTextField(configurationHandler: {(textFieldTime: UITextField!) in
            textFieldTime.placeholder = "Enter number of hours"
            textFieldTime.keyboardType = .decimalPad})
        
        
        
        let action = UIAlertAction(title: "Enter", style: UIAlertAction.Style.default, handler: { [self]_ in
            if let time = alert.textFields?.first?.text{
                self.activityTimes[indexPath] = time
                tableView.reloadRows(at: [indexPath], with: .automatic)
                
                let caloriesPerActivity = [
                    "Conditioning Exercise": [398,699,170,227],
                    "Dancing": [284,443],
                    "Running": [755,398],
                    "Sports": [312,369,170,312,341]
                ]
                
                self.caloriesBurned[self.activityTypes[indexPath.section]]![indexPath.row] = Double(Double(time)! * Double(caloriesPerActivity[self.activityTypes[indexPath.section]]![indexPath.row]))
                
            }
                
        })
        alert.addAction(action)
        present(alert, animated: true, completion: nil)
        
        

    }
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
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
