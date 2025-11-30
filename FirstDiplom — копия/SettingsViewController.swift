import UIKit
import SnapKit

final class SettingsViewController: UIViewController {
    
    private let buttonBack: UIButton = {
        let button = UIButton()
        button.setTitle("<BACK", for: .normal)
        button.setTitleColor(.black, for: .normal)
        button.layer.borderWidth = 1
        button.layer.cornerRadius = Constants.cornerRadius
        return button
    }()
    
    
    
    override func viewDidLoad() {
     super.viewDidLoad()
        view.backgroundColor = .white
        configureUI()
        
    }
    private func configureUI(){
        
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
        
        
    }
    
    
    
    private func backtoScreen() {
        navigationController?.popViewController(animated: true)
    }
}
