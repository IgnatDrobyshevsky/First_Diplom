import UIKit
import SnapKit

private let buttonBack: UIButton = {
    let button = UIButton()
    button.setTitle("<BACK", for: .normal)
    button.setTitleColor(.black, for: .normal)
    button.layer.borderWidth = 1
    button.layer.cornerRadius = Constants.cornerRadius
    return button
}()
private let labelNickname: UILabel = {
    let label = UILabel()
    label.textAlignment = .center
    label.font = .systemFont(ofSize: Constants.sizeFont, weight: .black)
    label.numberOfLines = 0
    label.textColor = .black
    return label
}()
private let labelLevel: UILabel = {
    let label = UILabel()
    label.textAlignment = .center
    label.font = .systemFont(ofSize: Constants.sizeFont, weight: .black)
    label.numberOfLines = 0
    label.textColor = .black
    return label
}()
private let labelCrashes: UILabel = {
    let label = UILabel()
    label.textAlignment = .center
    label.font = .systemFont(ofSize: Constants.sizeFont, weight: .black)
    label.numberOfLines = 0
    label.textColor = .black
    return label
}()

final class StatsViewController: UIViewController {
    
    var player = PlayerStats(nickname: "", level: 0, crashes: 0)
    
    
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        configureUI()
    }
    
    
    private func configureUI(){
         self.infoPlayers()
        

        view.addSubview(buttonBack)
        buttonBack.snp.makeConstraints { make in
            make.left.equalToSuperview().offset(Constants.baseOffsetMin)
            make.top.equalToSuperview().offset(Constants.baseOffsetMax)
            make.width.equalTo(Constants.baseWidhtSmall)

        }
        let actionBack = UIAction{_ in
            self.backtoScreen()
        }
        buttonBack.addAction(actionBack, for: .touchUpInside)
        
        view.addSubview(labelNickname)
        labelNickname.snp.makeConstraints { make in
            make.left.equalToSuperview().offset(Constants.baseOffsetMin)
            make.top.equalTo(buttonBack.snp.bottom).offset(Constants.baseOffsetMid)
        }
        view.addSubview(labelLevel)
        labelLevel.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalTo(buttonBack.snp.bottom).offset(Constants.baseOffsetMid)
        }
        view.addSubview(labelCrashes)
        labelCrashes.snp.makeConstraints { make in
            make.right.equalToSuperview().inset(Constants.baseOffsetMin)
            make.top.equalTo(buttonBack.snp.bottom).offset(Constants.baseOffsetMid)
        }
        
    }
    
    
    func infoPlayers() {
        labelNickname.text = "Никнейм: \n\(player.nickname)"
        labelLevel.text = "Уровень: \n\(player.level)"
        labelCrashes.text = "Аварий: \n\(player.crashes)"
    }
    
    private func backtoScreen() {
        navigationController?.popViewController(animated: true)
    }
}
