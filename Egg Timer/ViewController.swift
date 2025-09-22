//
//  ViewController.swift
//  Egg Timer
//
//  Created by Muhamed Alkhatib on 21/08/2020.
//

import UIKit
import AVFoundation
class ViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        progressView.progress = 0.0
        
    }
    var timer : Timer?
    var totalTime = 3
    var currentTime = 3
    var player : AVAudioPlayer!
    @IBOutlet weak var progressView: UIProgressView!
    @IBOutlet weak var eggImage: UIImageView!
    
    @IBAction func kindSegmentControl(_ sender: UISegmentedControl) {
       
        switch sender.selectedSegmentIndex {
        case 0 : eggImage.image = UIImage(named: "Soft")
                 totalTime = 3
        case 1 : eggImage.image = UIImage(named: "Medium")
            totalTime = 6
        case 2 : eggImage.image = UIImage(named: "hard")
            totalTime = 12
        default: break
        }
        progressView.progress = 0.0
        currentTime = totalTime
    }
    
    @IBAction func startButton(_ sender: UIButton) {
        if(timer != nil)
        {
            timer?.invalidate()
        }
        timer = Timer.scheduledTimer(timeInterval: 1, target: self, selector: #selector(updateTimer), userInfo: nil, repeats: true)
        
    }
    @objc func updateTimer(){
        if(currentTime != 0 ){
            print("\(currentTime) seconds left")
            currentTime -= 1
            progressView.progress = 1.0 - Float(currentTime)/Float(totalTime)
        }
        else {
            timer?.invalidate()
            guard let url  = Bundle.main.url(forResource: "A", withExtension: "wav") else { return }
            do{
            try AVAudioSession.sharedInstance().setCategory(.playback)
                try AVAudioSession.sharedInstance().setActive(true)
                self.player =   try AVAudioPlayer(contentsOf: url)
                self.player.play()
            }
            catch {
                print(error.localizedDescription)
            }
            let alert = UIAlertController(title: "gg", message: "the egg is done", preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "ok", style: .default, handler: nil))
            present(alert, animated: true, completion: nil)
        }
    }
}

