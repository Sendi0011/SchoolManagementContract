// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract SchoolManagement {
    address public owner;

    struct Student {
        uint256 id;
        string name;
        uint256 age;
    }

    struct Course {
        uint256 id;
        string name;
        address teacher;
    }

    mapping(uint256 => Student) public students;
    mapping(uint256 => Course) public courses;
    mapping(uint256 => mapping(uint256 => bool)) public enrollments; 

    uint256 public nextStudentId = 1;
    uint256 public nextCourseId = 1;

    event StudentAdded(uint256 id, string name, uint256 age);
    event CourseAdded(uint256 id, string name, address teacher);
    event StudentEnrolled(uint256 studentId, uint256 courseId);

    modifier onlyOwner() {
        require(msg.sender == owner, "Only owner can call this function");
        _;
    }

    constructor() {
        owner = msg.sender;
    }

    function addStudent(string memory _name, uint256 _age) public onlyOwner returns (uint256) {
        uint256 studentId = nextStudentId++;
        students[studentId] = Student(studentId, _name, _age);
        emit StudentAdded(studentId, _name, _age);
        return studentId;
    }

    function addCourse(string memory _name, address _teacher) public onlyOwner returns (uint256) {
        uint256 courseId = nextCourseId++;
        courses[courseId] = Course(courseId, _name, _teacher);
        emit CourseAdded(courseId, _name, _teacher);
        return courseId;
    }

    function enrollStudent(uint256 _studentId, uint256 _courseId) public onlyOwner {
        require(students[_studentId].id != 0, "Student does not exist");
        require(courses[_courseId].id != 0, "Course does not exist");
        enrollments[_studentId][_courseId] = true;
        emit StudentEnrolled(_studentId, _courseId);
    }

    function isEnrolled(uint256 _studentId, uint256 _courseId) public view returns (bool) {
        return enrollments[_studentId][_courseId];
    }

    function getStudent(uint256 _studentId) public view returns (Student memory) {
        return students[_studentId];
    }

    function getCourse(uint256 _courseId) public view returns (Course memory) {
        return courses[_courseId];
    }
}