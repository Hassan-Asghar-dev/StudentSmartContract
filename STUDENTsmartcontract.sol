// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract StudentManagement {

    // 1. Define Student struct
    struct Student {
        uint id;
        string name;
        uint age;
        string department;
        bool exists;
    }

    
    mapping(uint => Student) private students;
    
    function addStudent(
        uint _id,
        string memory _name,
        uint _age,
        string memory _department
    ) public {
        require(!students[_id].exists, "Student already exists");

        students[_id] = Student({
            id: _id,
            name: _name,
            age: _age,
            department: _department,
            exists: true
        });
    }

    function updateStudent(
        uint _id,
        string memory _name,
        uint _age,
        string memory _department
    ) public {
        require(students[_id].exists, "Student does not exist");

        students[_id].name = _name;
        students[_id].age = _age;
        students[_id].department = _department;
    }

    function getStudent(uint _id)
        public
        view
        returns (uint, string memory, uint, string memory)
    {
        require(students[_id].exists, "Student does not exist");

        Student memory s = students[_id];
        return (s.id, s.name, s.age, s.department);
    }
}
