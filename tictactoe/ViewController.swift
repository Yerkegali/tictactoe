//
//  ViewController.swift
//  tictactoe
//
//  Created by Yerkegali Abubakirov on 28.03.2026.
//

import UIKit

class ViewController: UIViewController {

    var player = 1
    var array = [0, 0, 0, 0, 0, 0, 0, 0, 0]
    var winArray = [[0, 1, 2], [3, 4, 5], [6, 7, 8], [0, 3, 6], [1, 4, 7], [2, 5, 8], [0, 4, 8], [2, 4, 6]]
    
    var winnerFound = false
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }
    
    @IBAction func game(_ sender: UIButton) {
        
        if array[sender.tag - 1] != 0 {
            return
        }
        
        array[sender.tag - 1] = player
        
        if player == 1 {
            sender.setBackgroundImage(UIImage(named: "x"), for: .normal)
            player = 2
        } else {
            sender.setBackgroundImage(UIImage(named: "o"), for: .normal)
            player = 1
        }
        
        for win in winArray {
            if array[win[0]] == array[win[1]] && array[win[1]] == array[win[2]] && array[win[2]] == 1 {
                print("X wins")
                                
                let alert = UIAlertController(title: "X win", message: "X win", preferredStyle: .alert)
                alert.addAction(UIAlertAction(title: "OK", style: .default, handler: { UIAlertAction in
                    self.clearBoard()
                }))
                
                present(alert, animated: true)
                return
            }
            
            if array[win[0]] == array[win[1]] && array[win[1]] == array[win[2]] && array[win[2]] == 2 {
                print("0 wins")
                
                
                let alert = UIAlertController(title: "0 win", message: "0 win", preferredStyle: .alert)
                alert.addAction(UIAlertAction(title: "OK", style: .default, handler: { UIAlertAction in
                    self.clearBoard()
                }))
                
                present(alert, animated: true)
                return
            }
        }
        
        if  !array.contains(0) {
            print("Draw")
            
            let alert = UIAlertController(title: "Draw", message: "Draw", preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "OK", style: .default, handler: { UIAlertAction in
                self.clearBoard()
            }))
            
            present(alert, animated: true)
            
        }
        
        
    }
    
    func clearBoard() {
        
        for i in 0...8 {
            let button = view.viewWithTag(i + 1) as! UIButton
            button.setBackgroundImage(nil, for: .normal)
            array[i] = 0
        }
        player = 1
    }
    


}

