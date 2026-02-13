// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract MiniStudentAttendance {

    struct Student {
        string name;
        uint age;
        bool present;
    }

    Student[] public students;

    event StudentAdded(uint studentId, string name, uint age);
    event AttendanceUpdated(uint studentId, bool present);

    function addStudent(string memory _name, uint _age) public {
        students.push(Student({
            name: _name,
            age: _age,
            present: false
        }));
        uint studentId = students.length - 1;
        emit StudentAdded(studentId, _name, _age);
    }

    function updateAttendance(uint _studentId, bool _present) public {
        require(_studentId < students.length, "Invalid student ID");
        students[_studentId].present = _present;
        emit AttendanceUpdated(_studentId, _present);
    }

    function getStudentCount() public view returns (uint) {
        return students.length;
    }
}
