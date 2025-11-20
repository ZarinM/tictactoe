//
//  ViewController.swift
//  tictactoe
//
//  Created by Зарина Муратова on 16.11.2025.
//

import UIKit

class ViewController: UIViewController {
    var player = 1
    var arrayBoard = [0,0,0,0,0,0,0,0,0]
    var winArray = [[0,1,2],[3,4,5],[6,7,8],[0,3,6],[1,4,7],[2,5,8],[0,4,8],[2,4,6]]
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }
    @IBAction func game(_ sender: UIButton) {
        print(sender.tag)
        if arrayBoard[sender.tag - 1] != 0 {
            return
        }
        arrayBoard[sender.tag-1] = player
        if player == 1 {
            sender.setBackgroundImage(UIImage(named: "x"), for: .normal)
            player = 2
        }
        else {
            sender.setBackgroundImage(UIImage(named: "o"), for: .normal)
            player = 1
        }
        
        for win in winArray {
            if arrayBoard[win[0]] == arrayBoard[win[1]] && arrayBoard[win[1]] == arrayBoard[win[2]] && arrayBoard[win[2]] == 1 {
                let alert = UIAlertController(title: "Congratulations!", message: "X win", preferredStyle: .alert)
                alert.addAction(UIAlertAction(title: "OK", style: .default, handler: { UIAlertAction in
                    self.clearBoard()
                }))
                present (alert, animated: true)
            }
        }
        for win in winArray {
            if arrayBoard[win[0]] == arrayBoard[win[1]] && arrayBoard[win[1]] == arrayBoard[win[2]] && arrayBoard[win[2]] == 2 {
                let alert = UIAlertController(title: "Congratulations!", message: "Y win", preferredStyle: .alert)
                alert.addAction(UIAlertAction(title: "OK", style: .default, handler: { UIAlertAction in
                    self.clearBoard()
                }))
                present (alert, animated: true)
            }
        }
        for win in winArray {
            if !arrayBoard.contains(0) {
                let alert = UIAlertController(title: "Ничья", message: "ничья", preferredStyle: .alert)
                alert.addAction(UIAlertAction(title: "OK", style: .default, handler: { UIAlertAction in
                    self.clearBoard()
                }))
                present (alert, animated: true)
            }
        }
    }
            func clearBoard() {
                for i in 0...8 {
                    let button = view.viewWithTag(i+1) as! UIButton
                    button.setBackgroundImage(nil, for: .normal)
                    arrayBoard[i] = 0
                }
                player = 1
            }
        }
    


