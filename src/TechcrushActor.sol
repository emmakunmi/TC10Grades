// license 
// version 
// contract
// import
// data types
    // mapping 
    // unint etc
// modifier
// errors
// require
// events
// recieive and fallback functions
// funtion

// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

contract TechcrushActors {

    address public techCrushORG;

    error wrongOrgCaller();
    error wrongTutor();
    error tutorAdded();
    error tutorRemoved();
    error wrongScore();
    //array
    address[] public arr_tutors;
    // if the tutors mapping is not returning true, we can fails some logics 
    mapping (address => bool) public m_tutors; 

    // The account that deploys the contract becomes the organisation
    constructor() {
        techCrushORG = msg.sender;
    }

    // CEI:(check, effect an interactions) IS A SECURITY PATTARN THAT IS USED FOR WRITING FUNCTION SOLIDITY
    // msg.sender:is the current account/address calling a function.
    // == is
    // != is not
    function addTutors(address _tutorAccount) public {
        //Checks: error handling
        // only the organiser can add a new tutor. error handler
        if (msg.sender !=  techCrushORG) {
            revert wrongOrgCaller();
        }
        // once a tutor has been added, he can be added again 
        if (m_tutors[_tutorAccount] == true) {
            revert tutorAdded();
        }
        // EFFECTS
        // check the m_tutor to true, so that the tutor have access to grade students 
        m_tutors[_tutorAccount] = true;
        // interaction
        // involves funds
    }


    function removeTutor(address _tutorAccount) public {
        if (msg.sender !=  techCrushORG) {
            revert wrongOrgCaller();
        }

        if (m_tutors[_tutorAccount] == false) {
            revert tutorRemoved();
        }

        m_tutors[_tutorAccount] = false;

    }
}
 contract r {
    
 }

 contract z {
    
 }