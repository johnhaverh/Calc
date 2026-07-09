// SPDX-License-Identifier: GPL-3.0

//Solidity version
pragma solidity >=0.8.2 <0.9.0;

/**
 * @title Calc
 * @dev johnhaverh
 */

 contract Calc {
    // variables section
    int256 public result;
    address public admin;

    // modifiers section
    modifier checkNumber(int256 num_) {
        if (num_ == 0) revert();
        _;
    }

     modifier onlyAdmin() {
        require(msg.sender == admin,"Not Allowed");
        _;
    }

    // events section
    event Addition(int256 num1_, int256 num2_, int256 result_);
    event Substraction(int256 num1_, int256 num2_, int256 result_);
    event Multiplayer(int256 num1_, int256 num2_, int256 result_);
    event Division(int256 num1_, int256 num2_, int256 result_);

    //contstructor section
    constructor(int256 firstResult_, address admin_) {
        result = firstResult_;
        admin = admin_;
    }

    // function section
    function addition(int256 num1_, int256 num2_) external returns(int256 result_){
        result_ = num1_ + num2_;
        result = result_;
        emit Addition(num1_, num2_,result_);
    }

    function substraction(int256 num1_, int256 num2_) external returns(int256 result_){
        result_ = num1_ - num2_;
        result = result_;
        emit Substraction(num1_, num2_,result_);
    }

    function multiplayer(int256 num1_, int256 num2_) external returns(int256 result_){
        result_ = num1_ * num2_;
        result = result_;
        emit Multiplayer(num1_, num2_,result_);
    }

    function division(int256 num1_, int256 num2_) external onlyAdmin() /*checkNumber(num2_)*/ returns(int256 result_){
        if(num2_ == 0) return 0;
        result_ = num1_ / num2_;
        result = result_;
        emit Division(num1_, num2_,result_);
    }
 }