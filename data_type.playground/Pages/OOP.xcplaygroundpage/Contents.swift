class ElectricCar {
    var brand: String
    var speed: Int

    init(brand: String, speed: Int) {
        self.brand = brand
        self.speed = speed
    }

    func drive() {
        print("\(brand) is driving at \(speed) km/h")
    }
}


class Person {
    var name: String
    var age: Int

    init(name: String, age: Int) {
        self.name = name
        self.age = age
    }
}

class Student {
    var name: String
    var grade: Int

    init(name: String, grade: Int) {
        self.name = name
        self.grade = grade
    }

    convenience init(name: String) {
        self.init(name: name, grade: 0)
    }
}

//Deinitializers (Cleanup)
//When an object is destroyed, Swift calls deinit.
class FileHandler {
    init() {
        print("File opened")
    }
    deinit {
        print("File closed")
    }
}

/// 3. Encapsulation (Data Hiding)


class BankAccount {
    private var balance = 0.0

    func deposit(amount: Double) {
        balance += amount
    }

    func getBalance() -> Double {
        return balance
    }
}



/// Inheritance

class Vehicle {
    func move() {
        print("Vehicle is moving")
    }
}

class Car: Vehicle {
    override func move() {
        print("Car is driving")
    }
}

let c = Car()
c.move()  // Car is driving


///

class Animal {
    func speak() {
        print("Some sound")
    }
}

class Dog: Animal {
    override func speak() {
        print("Bark!")
    }
}

let animal: Animal = Dog()
animal.speak()  // Bark!


/// Abstraction

protocol Shape {
    func area() -> Double
}

class Circle: Shape {
    var radius: Double
    init(radius: Double) { self.radius = radius }

    func area() -> Double {
        return 3.14 * radius * radius
    }
}


//Static Members
//Used for properties/methods that belong to the class itself, not to instances.
class MathUtils {
    static func square(_ n: Int) -> Int {
        return n * n
    }
}

print(MathUtils.square(4))

// method overload

class Calculator {
    func add(_ a: Int, _ b: Int) -> Int { a + b }
    func add(_ a: Double, _ b: Double) -> Double { a + b }
}


///


protocol Workable {
    func work()
}

class Human {
    var name: String
    init(name: String) { self.name = name }
    func introduce() {
        print("Hi, I'm \(name)")
    }
}

class Employee: Human, Workable {
    var jobTitle: String
    
//    init(jobTitle: String) {
//        self.jobTitle = jobTitle
//        super.init(name: "Name")
//    }

    init(name: String, jobTitle: String) {
        self.jobTitle = jobTitle
        super.init(name: name)
    }

    func work() {
        print("\(name.uppercased()) is working as a \(jobTitle)")
    }

    override func introduce() {
        print("Hi, I'm \(name), a \(jobTitle)")
    }
}

let emp = Employee(name: "kyaw thiha",jobTitle: "iOS Developer")
emp.introduce()
emp.work()
