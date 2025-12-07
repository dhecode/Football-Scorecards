//
//  ChanceViewController.swift
//  Storyprompt
//
//  Created by Utkarsh on 06/12/25.
//

import UIKit

class ChantsViewController:UIViewController{
    
    
    
    private lazy var tableVw: UITableView = {
        let tv = UITableView()
        tv.translatesAutoresizingMaskIntoConstraints = false
        tv.backgroundColor = .clear
        tv.rowHeight = UITableView.automaticDimension
        tv.estimatedRowHeight = 44
        tv.separatorStyle = .none
        tv.register(UITableViewCell.self, forCellReuseIdentifier: "Cell")
        tv.register(TeamTableViewCell.self, forCellReuseIdentifier: TeamTableViewCell.cellId)
        return tv
    }()
    //MARK: Lifecycle
    override func loadView(){
        super.loadView()
        setup()
    }
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.view.backgroundColor = .systemBlue
        
        // Add table view to the view
        
        
        
    }
}
    // adding
private extension ChantsViewController{
    func setup(){
        
        tableVw.dataSource=self
        self.view.addSubview(tableVw)
        NSLayoutConstraint.activate([
            tableVw.topAnchor.constraint(equalTo: self.view.safeAreaLayoutGuide.topAnchor),
            tableVw.bottomAnchor.constraint(equalTo: self.view.safeAreaLayoutGuide.bottomAnchor),
            tableVw.leadingAnchor.constraint(equalTo: self.view.safeAreaLayoutGuide.leadingAnchor),
            tableVw.trailingAnchor.constraint(equalTo: self.view.safeAreaLayoutGuide.trailingAnchor),
        ])
    }
}

//MARK: UITableViewDataSource

extension ChantsViewController : UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 1
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableVw.dequeueReusableCell(withIdentifier: TeamTableViewCell.cellId,for:indexPath) as! TeamTableViewCell
        cell.configure()
        return cell
        
        //stubs
        //id used
//        switch indexPath.row{
//        case 0:
//            cell.backgroundColor = .systemTeal
//        case 1:
//            cell.backgroundColor = .systemGray
//        case 2:
//            cell.backgroundColor = .systemPink
//        default:
//            break;
//        }
//        return cell;
    }
    
   
}
    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */


