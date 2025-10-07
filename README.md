# DemoState

A SwiftUI demonstration project that showcases the importance of `@State` and `@Observable` for reactive UI updates.

## Overview

This project demonstrates a fundamental concept in SwiftUI: how data changes trigger UI updates. It shows what happens when you use or omit the `@State` property wrapper for local state and the `@Observable` macro for custom classes.

## Project Structure

```
DemoState/
├── DemoState/
│   ├── DemoStateApp.swift      # Main app entry point
│   ├── ContentView.swift       # Main view with state demonstrations
│   └── Account.swift           # Custom class (MyNumber) for Observable demo
└── README.md
```

## Key Concepts Demonstrated

### 1. @State Property Wrapper

The `@State` property wrapper is essential for managing local state in SwiftUI views. Without it, changes to variables won't trigger UI updates.

**Example in ContentView.swift:**
```swift
@State var number = 3  // ✅ With @State - UI updates when value changes
// var number = 3      // ❌ Without @State - UI won't update
```

### 2. @Observable Macro

The `@Observable` macro (introduced in iOS 17) makes custom classes observable, allowing SwiftUI to automatically track changes to their properties.

**Example in Account.swift:**
```swift
@Observable  // ✅ With @Observable - UI updates when properties change
class MyNumber {
    var number = 0
    
    func increment() {
        number = number + 1
    }
}

// Without @Observable:
// class MyNumber { ... }  // ❌ UI won't update when properties change
```

## How to Test the Concepts

### Testing @State Behavior

1. **With @State (Current setup):**
   - Run the app
   - Tap "Increment" button
   - ✅ The number display updates correctly

2. **Without @State:**
   - Comment out `@State` on line 12 in `ContentView.swift`
   - Uncomment the regular `var number = 3` declaration
   - Update the button action and Text view to use `number` instead of `number2.number`
   - ❌ The UI won't update even though the value changes

### Testing @Observable Behavior

1. **With @Observable (Uncommented):**
   - Uncomment `@Observable` on line 10 in `Account.swift`
   - ✅ The UI updates when `number2.increment()` is called

2. **Without @Observable (Current setup):**
   - Keep `@Observable` commented out (as shown in the Dutch comment)
   - ❌ The UI won't update when calling `number2.increment()`

## Code Comments

The project includes helpful Dutch comments that explain the behavior:

- `"Als de Class niet observable is dan increment number2 niet in Contentview"` 
  - Translation: "If the Class is not observable then number2 doesn't increment in ContentView"

- `"als var number niet @State is dan increment number niet"`
  - Translation: "if var number is not @State then number doesn't increment"

## Requirements

- iOS 17.0+
- Xcode 15.0+
- SwiftUI

## Getting Started

1. Clone or download this repository
2. Open `DemoState.xcodeproj` in Xcode
3. Build and run the project
4. Experiment with commenting/uncommenting the `@State` and `@Observable` annotations to see the differences

## Learning Outcomes

After exploring this demo, you will understand:

- Why `@State` is necessary for local state management in SwiftUI
- How `@Observable` makes custom classes reactive in SwiftUI
- The consequences of omitting these important property wrappers and macros
- The difference between data changing in memory vs. UI actually updating

## Related SwiftUI Concepts

- `@StateObject` and `@ObservableObject` (pre-iOS 17 approach)
- `@Binding` for sharing state between views
- `@EnvironmentObject` for app-wide state management
- The new Observation framework introduced in iOS 17

## Author

Created by Milan on 07/10/2025