using { employee.demo as my } from '../db/schema';

service EmployeeService
@(path:'/EmployeeService',
  requires:'authenticated-user') {

    @restrict:[
        {
            grant:'READ',
            to:'EmployeeViewer'
        },
        {
            grant:[
                'READ',
                'CREATE',
                'UPDATE',
                'DELETE'
            ],
            to:'EmployeeAdmin',
            where:'department = $user.Department'
        }
    ]

    entity Employees as projection on my.Employees;

    entity Departments as projection on my.Departments;

}