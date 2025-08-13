//
//  ReportViewController.swift
//  CSC308Hw7
//
//  Created by Wheeler, Kameron L. on 4/27/25.
//

import UIKit

class ReportViewController: UIViewController {
    
    
    @IBOutlet weak var BMRLabel: UILabel!
    
    @IBOutlet weak var totalCaloriesLabel: UILabel!
    @IBOutlet weak var activityCalorieView: UITextView!
    
    
    override func viewDidAppear(_ animated: Bool) {
        let settingsVC = tabBarController!.viewControllers![2] as! SettingsViewController
        let activitiesVC = tabBarController!.viewControllers![0] as! ActivitiesLogViewController
        BMRLabel.text = String(settingsVC.baseBMR)
        activityCalorieView.text = ""
        var totalCalories = 0.0
        for cal in 0 ..< activitiesVC.caloriesBurned.count{
            for column in 0 ..< activitiesVC.caloriesBurned[activitiesVC.activityTypes[cal]]!.count{
                
                totalCalories += activitiesVC.caloriesBurned[activitiesVC.activityTypes[cal]]![column]
                
                if activitiesVC.caloriesBurned[activitiesVC.activityTypes[cal]]![column] != 0.0{
                    activityCalorieView.text.append("\(activitiesVC.activities[activitiesVC.activityTypes[cal]]![column]):  \(activitiesVC.caloriesBurned[activitiesVC.activityTypes[cal]]![column])\n")
                }
                
            }
        }
        totalCaloriesLabel.text = String(totalCalories)
        
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        
        BMRLabel.text = String()
        totalCaloriesLabel.text = "0"
        
       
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
