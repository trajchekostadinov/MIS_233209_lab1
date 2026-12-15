import 'package:flutter_exercise/models/exam.dart';

final List<Exam> examsData = [
  Exam(subjectName: "Advanced Programming",
  dateTime: DateTime(2026,10,24,14,30), 
  rooms: ['lab1','lab2']),


  Exam(subjectName: "Robotics",
  dateTime: DateTime(2026,11,14,19,20), 
  rooms: ['lab3','lab4']),


  Exam(subjectName: "Introduction to data science",
  dateTime: DateTime(2026,04,10,09,40), 
  rooms: ['lab5','lab6']),


  Exam(subjectName: "Data Bases",
  dateTime: DateTime(2026,03,07,10,40), 
  rooms: ['lab7','lab8']),

  Exam(
    subjectName: 'Discrete Mathematics',
    dateTime: DateTime(2026, 11, 25, 9, 30),
    rooms: ['lab2'],
  ),
  Exam(
    subjectName: 'Structured Programming',
    dateTime: DateTime(2027, 2, 9, 13, 0),
    rooms: ['lab13','Amphiteater FINKI'],
  ),
  Exam(
    subjectName: 'Advanced Web Design',
    dateTime: DateTime(2026, 12, 22, 15, 30),
    rooms: ['Barack 3.2', 'Barack 2.2'],
  ),
  Exam(
    subjectName: 'IT Security',
    dateTime: DateTime(2027, 1, 30, 11, 30),
    rooms: ['Amphiteathre MF'],
  ),

  Exam(
    subjectName: 'IT Management',
    dateTime: DateTime(2027, 1, 30, 11, 30),
    rooms: ['Amphiteathre FINKI'],
  ),


  Exam(
    subjectName: 'Data Structures',
    dateTime: DateTime(2027, 1, 30, 11, 30),
    rooms: ['lab215', 'lab138'],
  ),

  Exam(
    subjectName: 'Calculus',
    dateTime: DateTime(2027, 1, 30, 11, 30),
    rooms: ['223','lab12'],
  ),

  Exam(
    subjectName: 'Mobile Informations Systems',
    dateTime: DateTime(2027, 1, 30, 11, 30),
    rooms: ['lab315','lab215'],
  ),
];