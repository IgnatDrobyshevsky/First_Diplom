import UIKit
import SnapKit
import Kingfisher

private let imageView:UIImageView = {
    let imageView = UIImageView()
    imageView.contentMode = .scaleAspectFill
    return imageView
}()
private let buttonStart: UIButton = {
    let button = UIButton()
    button.setTitle("START", for: .normal)
    button.setTitleColor(.white, for: .normal)
    button.layer.borderWidth = 2
    button.layer.cornerRadius = 12
    return button
}()
private let buttonStats: UIButton = {
    let button = UIButton()
    button.setTitle("RECORDS", for: .normal,)
    button.setTitleColor(.white, for: .normal)
    button.layer.borderWidth = 2
    button.layer.cornerRadius = 12
    return button
}()
private let buttonSettings: UIButton = {
    let button = UIButton()
    button.setTitle("SETTINGS", for: .normal)
    button.setTitleColor(.white, for: .normal)
    button.layer.borderWidth = 2
    button.layer.cornerRadius = 12
    
    return button
}()


final class ViewController: UIViewController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = .white
        configureUI()
    }
    private func configureUI(){
       
        let url = URL(string: Constants.imageMainURL)
        imageView.kf.setImage(with: url)
        
        view.addSubview(imageView)
        imageView.snp.makeConstraints { make in
            make.left.right.equalToSuperview()
            make.height.width.equalToSuperview()
        }
        view.addSubview(buttonStart)
        buttonStart.snp.makeConstraints { make in
            make.bottom.equalToSuperview().inset(Constants.bottomOffsetMax)
            make.centerX.equalToSuperview()
            make.width.equalTo(Constants.baseWidhtMain)
            make.height.equalTo(Constants.baseHeightMain)
        }
        let actionStart = UIAction {_ in
            self.buttonStartPress()
        }
        buttonStart.addAction(actionStart, for: .touchUpInside)
        
        view.addSubview(buttonStats)
        buttonStats.snp.makeConstraints { make in
            make.bottom.equalToSuperview().inset(Constants.bottomOffsetMid)
            make.centerX.equalToSuperview()
            make.width.equalTo(Constants.baseWidhtMain)
            make.height.equalTo(Constants.baseHeightMain)
        }
        let actionStats = UIAction {_ in
            self.buttonStatsPress()
        }
        buttonStats.addAction(actionStats, for: .touchUpInside)
        
        view.addSubview(buttonSettings)
        buttonSettings.snp.makeConstraints { make in
            make.bottom.equalToSuperview().inset(Constants.bottomOffsetMin)
            make.centerX.equalToSuperview()
            make.width.equalTo(Constants.baseWidhtMain)
            make.height.equalTo(Constants.baseHeightMain)
        }
        let actionSettings = UIAction {_ in
            self.buttonSettingsPress()
        }
        buttonSettings.addAction(actionSettings, for: .touchUpInside)
    }
    func buttonStartPress() {
        let controllerGame = GameViewController()
//        controllerGame.modalTransitionStyle = .partialCurl
//        controllerGame.modalPresentationStyle = .fullScreen
        navigationController?.pushViewController(controllerGame, animated: true)
    }
    private func buttonStatsPress() {
        let controllerStats = StatsViewController()
        controllerStats.modalTransitionStyle = .crossDissolve
        controllerStats.modalPresentationStyle = .fullScreen
        let player = PlayerStats(nickname: "Игнат", level: 1, crashes: 0)
        controllerStats.player = player
        navigationController?.pushViewController(controllerStats, animated: true)
        
        
        
    }
    private func buttonSettingsPress() {
        let controllerSettings = SettingsViewController()
        navigationController?.pushViewController(controllerSettings, animated: true)
    }
}
