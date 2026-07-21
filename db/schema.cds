namespace employee.demo;

entity Departments {

    key deptID : Integer;

    deptName   : String;

}

entity Employees {

    key empID      : Integer;

    empName        : String;

    salary         : Decimal(10,2);

    department     : String;

    deptID         : Integer;

    dept           : Association to Departments
                     on dept.deptID = deptID;

}
