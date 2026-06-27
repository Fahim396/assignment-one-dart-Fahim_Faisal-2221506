// Question 5: Advanced Features & Mixins (Difficulty: 5/5) ⭐⭐⭐⭐⭐
/**
 * EXPECTED OUTPUT:
 * Manager: John Smith (ID: M001, Department: IT, Team Size: 5)
 * Job Title: Manager
 * Base Salary: 8000.0
 * Calculated Salary: 9000.0
 * Payment processed: 9000.0
 * Report: Monthly report for John Smith in IT department
 * 
 * Developer: Alice Johnson (ID: D001, Department: IT, Language: Dart)
 * Job Title: Senior Developer
 * Base Salary: 6000.0
 * Calculated Salary: 6500.0
 * Payment processed: 6500.0
 */

// 1. Mixin Payable:
mixin Payable {
  double calculateSalary(double baseSalary, double bonus) {
    // TODO: Calculate total salary (base + bonus)
    return baseSalary + bonus;
  }

  void processPayment(double amount) {
    // TODO: Process payment and print "Payment processed: <amount>"
    print("Payment processed: $amount");
  }
}

// 2. Mixin Reportable:
mixin Reportable {
  String generateReport(String employeeName, String department) {
    // TODO: Generate and return report string
    return "Report: Monthly report for $employeeName in $department department";
  }
}

// 3. Abstract Class Employee:
abstract class Employee {
  String name;
  String id;
  String department;

  Employee(this.name, this.id, this.department);

  String getJobTitle();
  double getBaseSalary();

  void displayInfo() {
    // TODO: Display employee information   
    print("Employee: $name (ID: $id, Department: $department)");}
}

// 4. Concrete Classes:

class Manager extends Employee with Payable, Reportable {
  int teamSize;

  Manager(String name, String id, String department, this.teamSize)
      : super(name, id, department);

  @override
  String getJobTitle() {
    // TODO: Return manager job title
    return "Manager";
  }

  @override
  double getBaseSalary() {
    // TODO: Return manager base salary
    return 8000.0;
  }

  @override
  void displayInfo() {
    // TODO: Override to show manager-specific info
    print(
        "Manager: $name (ID: $id, Department: $department, Team Size: $teamSize)");
  }
}

// Developer class
class Developer extends Employee with Payable {
  String programmingLanguage;

  Developer(String name, String id, String department, this.programmingLanguage)
      : super(name, id, department);

  @override
  String getJobTitle() {
    // TODO: Return developer job title
    return "Senior Developer";
  }

  @override
  double getBaseSalary() {
    // TODO: Return developer base salary
    return 6000.0;
  }

  @override
  void displayInfo() {
    // TODO: Override to show developer-specific info
    print(
        "Developer: $name (ID: $id, Department: $department, Language: $programmingLanguage)");
  }
}

void main() {
  // TODO: Create one Manager and one Developer
  Manager manager = Manager("John Smith", "M001", "IT", 5);
  Developer developer = Developer("Alice Johnson", "D001", "IT", "Dart");

  // TODO: Demonstrate salary calculation and payment processing for both
  manager.displayInfo();
  double managerSalary =
      manager.calculateSalary(manager.getBaseSalary(), 1000.0);
  print("Job Title: ${manager.getJobTitle()}");
  print("Base Salary: ${manager.getBaseSalary()}");
  print("Calculated Salary: $managerSalary");
  manager.processPayment(managerSalary);

  String report = manager.generateReport(manager.name, manager.department);
  print("Report: ${report.replaceFirst("Report: ", "")}");

  print("");

  developer.displayInfo();
  double developerSalary =
      developer.calculateSalary(developer.getBaseSalary(), 500.0);
  print("Job Title: ${developer.getJobTitle()}");
  print("Base Salary: ${developer.getBaseSalary()}");
  print("Calculated Salary: $developerSalary");
  developer.processPayment(developerSalary);

}