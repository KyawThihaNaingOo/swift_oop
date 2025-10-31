import UIKit

var greeting = "Hello, playground"
var age:Int = 10
let id = "3/RWQ/5678"

sayGreeting(name: "hello world", age)

func sayGreeting(name: String, _ age: Int) -> String {
    age
    return name
}


let books = ["Fiction","Magazine", "Story"]


extension String {
    var reversedString: String { String(self.reversed()) }
}
print("Hello".reversedString)


var fruits = ["Apple", "Banana", "Orange"]
fruits.append("Mango")
print(fruits[0]) // Apple

var colors: Set = ["Red", "Green", "Blue"]
colors.insert("Yellow")

var name = "kyaw"
age = 30
print("My name is \(name) and I am \(age) years old.")

let grade = "A"
switch grade {
case "A": print("Excellent")
case "B": print("Good")
default: print("Try harder")
}

for i in 1...5 {
    print("Number \(i)")
}

var n = 0
while n < 3 {
    print("Count: \(n)")
    n += 1
}


fruits.append("Mango")
print(fruits[0]) // Apple

var person = ["name": "Kyaw", "age": "20"]
print(person["name"]!)

for (key, value) in person {
    print("\(key): \(value)")
}

func findIndex(of value: Int, in array: [Int]) -> Int? {
    return array.firstIndex(of: value)
}
var nickname: String? = nil
nickname = "K"
if let name = nickname {
    print("Nickname: \(name)")
}


struct Product {
    var name: String
    var price: Double
}
var p1 = Product(name: "Book", price: 9.99)


class Animal {
    func sound() { print("Some sound") }
}
class Dog: Animal {
    override func sound() { print("Bark!") }
}
Dog().sound()

let greet = { (name: String) in
    print("Hello \(name)")
}
greet("Swift")

func operate(a: Int, b: Int, action: (Int, Int) -> Int) -> Int {
    return action(a, b)
}

let result = operate(a: 5, b: 3) { $0 + $1 }
print(result) // 8

enum Direction {
    case north, south, east, west
}

let move = Direction.north
switch move {
case .north: print("Go up")
default: print("Other way")
}

protocol Drivable {
    func drive()
}

struct Car: Drivable {
    func drive() { print("Driving car") }
}


func swapValues<T>(_ a: inout T, _ b: inout T) {
    let temp = a
    a = b
    b = temp
}

enum FileError: Error {
    case notFound
}

func readFile(name: String) throws {
    throw FileError.notFound
}

do {
    try readFile(name: "data.txt")
} catch {
    print("Error: \(error)")
}

func fetchData() async -> String {
    "Data fetched"
}

Task {
    print(await fetchData())
}



var score = 0 {
    didSet {
        print("Score updated: \(score)")
    }
}
score = 10

/// Inheritance
protocol Flyable {
    func fly()
}

class Bird {
    var name: String
    init(name: String) {
        self.name = name
    }
    func makeSound() {
        print("Chirp!")
    }
}

class Eagle: Bird, Flyable {
    func fly() {
        print("\(name) is flying high!")
    }
}
