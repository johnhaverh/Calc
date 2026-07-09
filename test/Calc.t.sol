// SPDX-License-Identifier: GPL-3.0

//Solidity version
pragma solidity >=0.8.2 <0.9.0;

//import "../src/Calc.sol";
//import {Test} from "forge-std/Test.sol";
import "forge-std/Test.sol";
import {Calc} from "../src/Calc.sol";

contract CalcTest is Test {

    Calc calc;
    int256 public fisrtResult = 100;
    address public admin = vm.addr(1);
    address public randomUser = vm.addr(2);

    function setUp() public {
        calc = new Calc(fisrtResult, admin);
    }

    // Unit testing

    function testCheckFirstResult() public view {
        int256 result_ = calc.result();
        assert(result_ == fisrtResult);
    }

    function testAddition() public {
        int256 num1_ = 10;
        int256 num2_ = 20;
        int256 expectedResult = num1_ + num2_;
        int256 result = calc.addition(num1_, num2_);
        assertEq(result, expectedResult);
    }

    function testSubstraction() public {
        int256 num1_ = 10;
        int256 num2_ = 20;
        int256 expectedResult = num1_ - num2_;
        int256 result = calc.substraction(num1_, num2_);
        assertEq(result, expectedResult);
    }

    function testMultiplayer() public {
        int256 num1_ = 10;
        int256 num2_ = 20;
        int256 expectedResult = num1_ * num2_;
        int256 result = calc.multiplayer(num1_, num2_);
        assertEq(result, expectedResult);
    }

    function testDivisionByZero() public {
        int256 num1_ = 10;
        int256 num2_ = 0;
        vm.expectRevert();
        calc.division(num1_, num2_);
    }

    function testDivisionByZeroAdmin() public {
        // user impersonation
        vm.startPrank(admin);
        int256 num1_ = 10;
        int256 num2_ = 0;
        vm.expectRevert();
        calc.division(num1_, num2_);
        vm.stopPrank();
    }

    function testDivisionNotAdminRevert() public {
        // user impersonation
        vm.startPrank(randomUser);
        int256 num1_ = 40;
        int256 num2_ = 20;
        vm.expectRevert();
        calc.division(num1_, num2_);    
        vm.stopPrank();
    }

    function testDivisionAdmin() public {
        // user impersonation
        vm.startPrank(admin);
        int256 num1_ = 40;
        int256 num2_ = 20;
        calc.division(num1_, num2_);    
        vm.stopPrank();
    }

    function testDivisionDefaultUser() public {
        // user impersonation
        int256 num1_ = 40;
        int256 num2_ = 20;
        console.log(msg.sender);
        vm.expectRevert();
        calc.division(num1_, num2_);    
    }

    function testDivisionOK() public {
        vm.startPrank(admin);
        int256 num1_ = 40;
        int256 num2_ = 20;
        int256 expectedResult = num1_ / num2_;
        int256 result = calc.division(num1_, num2_);
        assertEq(result, expectedResult);
        vm.stopPrank();
    }

    function testFuzzingDivision(int256 num1_, int256 num2_) public {
        vm.startPrank(admin);
        calc.division(num1_, num2_);
        vm.stopPrank();
    }

    // function test_Increment() public {
    //     counter.increment();
    //     assertEq(counter.number(), 1);
    // }

    // function testFuzz_SetNumber(uint256 x) public {
    //     counter.setNumber(x);
    //     assertEq(counter.number(), x);
    // }
}
