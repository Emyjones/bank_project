//SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;


contract bankProject1 {
   struct accounts {
       string name;
       uint256 accountBalance;
       address accountAddress;
       bool AccountStatus;
       // bytes bvn;
   }


   uint256 public totalAmountInBank;
   // mapping key address to the value accounts
   mapping (address => accounts) public differentAccounts;
   // 1. bank can create different bank accounts
   // account creator
   //
   function createAccount(string memory _name) public {
       differentAccounts[msg.sender] = accounts({
           name: _name,
           accountBalance: 0,
           accountAddress: msg.sender,
           AccountStatus: true
       });




   }
   // 2. user deposit money into differnt bank acccounts
       // payable
       // msg.value
   function userDeposit() public payable {
       // pull out his bank account
       differentAccounts[msg.sender].accountBalance = differentAccounts[msg.sender].accountBalance + msg.value;


       // totalAmountInBank = totalAmountInBank + msg.value;
       totalAmountInBank += msg.value;
   }


   // 3. owner of account can withdraw money from an account
   function userWIthdraw(uint256 amount) public {
       //CEI CHECK- EFFECT - INTERACTION
       // EFFECT
       differentAccounts[msg.sender].accountBalance = differentAccounts[msg.sender].accountBalance - amount;
       //INTERACTION
       (bool isWithdrawn, ) = payable(msg.sender).call{value:amount};
       require(isWithdrawn, "it cancelled joor");


       totalAmountInBank -= amount;
      
   }


   // 4. owner a can transfer to owner b
   function transferToAccount(address _recipient, uint256 _amount) public {
       // CHECK - EFFECT - INTERACTION
       // CHECK
       require(differentAccounts[msg.sender].AccountStatus, "Account is closed");
       require(differentAccounts[_recipient].AccountStatus, "Recipient account is closed");
       require(differentAccounts[msg.sender].accountBalance >= _amount, "Insufficient balance");
       
       // EFFECT
       differentAccounts[msg.sender].accountBalance -= _amount;
       differentAccounts[_recipient].accountBalance += _amount;
   }

   // 5.  close an account
   function closeAccount() public {
       require(differentAccounts[msg.sender].AccountStatus, "Account is already closed");
       require(differentAccounts[msg.sender].accountBalance == 0, "Please withdraw all funds before closing");
       
       differentAccounts[msg.sender].AccountStatus = false;
   }
}

