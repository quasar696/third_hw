import UIKit

// 1.

func getLastNotNilValue(from optionals: [Any?]) -> Any? {
    var lastNonNil: Any? = nil
    
    for optional in optionals {
        if let value = optional {
            lastNonNil = value
        }
    }
    return lastNonNil
}

let optionals: [Any?] = ["Hello", nil, 42, nil, nil, 3.14]
let optionals2: [Any?] = [nil, nil, nil, nil, nil, nil]
if let lastValue = getLastNotNilValue(from: optionals) {
    print("Last non-nil value: \(lastValue)")
} else {
    print("All values are nil.")
}

// 2.
print("result divider -----------------------------------------------------------------------------")

func replaceNilsWithzeroin(in dictionary: [String: Int?]) -> [String: Int] {
    var newDictionary: [String: Int] = [:]
    
    for (key, value) in dictionary {
        if let actualValue = value {
            newDictionary[key] = actualValue
        } else {
            newDictionary[key] = 0
        }
    }

    
    return newDictionary
}

let dictionary: [String: Int?] = [
    "one": 1,
    "two": nil,
    "three": 3,
    "four": nil
]

print(replaceNilsWithzeroin(in: dictionary))

// 3.
print("result divider -----------------------------------------------------------------------------")

struct Person {
    var name: String?
    var age: Int?
    var address: String?
}

func filterPersons(withNameAndAge persons: [Person]) -> [Person] {
    return persons.filter { person in
        return person.name != nil && person.age != nil
    }
}

func printPersons(_ persons: [Person]) {
    for person in persons {
        if let name = person.name, let age = person.age {
            print("Name: \(name), Age: \(age)")
        }
    }
}

let people: [Person] = [
    Person(name: "Chris", age: 30, address: "999 Street"),
    Person(name: nil, age: 25, address: "333 Street"),
    Person(name: "Jason", age: nil, address: "555 Street"),
    Person(name: "Justin", age: 40, address: nil)
]

let filteredPeople = filterPersons(withNameAndAge: people)
printPersons(filteredPeople)

// 4.
print("result divider -----------------------------------------------------------------------------")

func convertToInt(_ input: String) -> Int? {
    var result = ""
    
    for char in input {
        if char.isNumber {
            result.append(char)
        }
    }
    
    if result.isEmpty {
        return nil
    }
    
    return Int(result)
}

if let number = convertToInt("123") {
    print("The extracted number is \(number)")
} else {
    print("No digits found in the string.")
}

if let number = convertToInt("abc") {
    print("The extracted number is \(number)")
} else {
    print("No digits found in the string.")
}

if let number = convertToInt("1ab345c6") {
    print("The extracted number is \(number)")
} else {
    print("No digits found in the string.")
}

