//
//  TeamTableViewCell.swift
//  Storyprompt
//
//  Created by Utkarsh on 07/12/25.
//

import UIKit

class TeamTableViewCell: UITableViewCell {
    
    static let cellId = "TeamTableViewCell"
    
    private lazy var containerVw : UIView = {
        
        let vw = UIView()
        vw.translatesAutoresizingMaskIntoConstraints = false
        return vw
    }()
    
    private lazy var contentStackVw: UIStackView={
        
        let stackVwv = UIStackView()
        stackVwv.translatesAutoresizingMaskIntoConstraints = false
        stackVwv.spacing = 5
        stackVwv.axis = .vertical
        return stackVwv
    }()
    
    private lazy var nameLbl : UILabel = {
        
        let lbl = UILabel()
        lbl.translatesAutoresizingMaskIntoConstraints = false
        lbl.numberOfLines = 0
        lbl.font = .systemFont(ofSize: 12, weight: .medium)
        lbl.textColor = .white
        return lbl
    }()
    
    private lazy var foundedLbl : UILabel = {
        
        let lbl = UILabel()
        lbl.translatesAutoresizingMaskIntoConstraints = false
        lbl.numberOfLines = 0
        lbl.font = .systemFont(ofSize: 12, weight: .medium)
        lbl.textColor = .white
        return lbl
    }()
    
    private lazy var jobLbl : UILabel = {
        
        let lbl = UILabel()
        lbl.translatesAutoresizingMaskIntoConstraints = false
        lbl.numberOfLines = 0
        lbl.font = .systemFont(ofSize: 10, weight: .medium)
        lbl.textColor = .white
        return lbl
    }()
    private lazy var infoLbl : UILabel = {
        
        let lbl = UILabel()
        lbl.translatesAutoresizingMaskIntoConstraints = false
        lbl.numberOfLines = 0
        lbl.font = .systemFont(ofSize: 10, weight: .medium)
        lbl.textColor = .white
        return lbl
    }()
    
    
    func configure()
    {
        containerVw.backgroundColor = TeamType.arsenal.background
        
        nameLbl.text = "Arsenal"
        foundedLbl.text = "1800"
        jobLbl.text = "Current Manager : Mikel Areta"
        infoLbl.text = "lorem ipsume"
        
        
        self.contentView.addSubview(containerVw)
        
        containerVw.addSubview(contentStackVw)
        
        contentStackVw.addArrangedSubview(nameLbl)
        contentStackVw.addArrangedSubview(foundedLbl)
        contentStackVw.addArrangedSubview(jobLbl)
        contentStackVw.addArrangedSubview(infoLbl)
        
        NSLayoutConstraint.activate([
            containerVw.topAnchor.constraint(equalTo: self.contentView.topAnchor),
            containerVw.bottomAnchor.constraint(equalTo: self.contentView.bottomAnchor),
            containerVw.leadingAnchor.constraint(equalTo: self.contentView.leadingAnchor),
            containerVw.trailingAnchor.constraint(equalTo: self.contentView.trailingAnchor),
            
            contentStackVw.topAnchor.constraint(equalTo: self.containerVw.topAnchor,constant: 8),
            contentStackVw.bottomAnchor.constraint(equalTo: self.containerVw.bottomAnchor,constant: -8),
            contentStackVw.leadingAnchor.constraint(equalTo: self.containerVw.leadingAnchor,constant: 8),
            contentStackVw.trailingAnchor.constraint(equalTo: self.containerVw.trailingAnchor,constant: -8),
            
            
            
            
        ])
    }

}
