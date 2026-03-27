# Abstract Factory Design Pattern in iOS

## What is the Abstract Factory Design Pattern?

**Simple Explanation:** The Abstract Factory Pattern provides an interface for creating families of related or dependent objects without specifying their concrete classes - like a furniture factory that produces matching chairs, tables, and sofas from the same style collection.

The Abstract Factory Design Pattern is a creational design pattern that provides an interface for creating families of related or dependent objects without specifying their concrete classes. It allows you to create sets of related objects that work together, ensuring consistency across the family.

## Difference Between Factory Method and Abstract Factory

| Aspect | Factory Method | Abstract Factory |
|--------|----------------|------------------|
| **Purpose** | Creates a single product | Creates families of related products |
| **Scope** | One product type | Multiple related product types |
| **Flexibility** | Subclasses decide product type | Client chooses product family |
| **Complexity** | Simpler, single method | More complex, multiple methods |
| **Use Case** | When you need different variants of one product | When you need consistent sets of related products |
| **Example** | Creating different types of buttons | Creating UI themes (buttons + labels + text fields) |

**Key Difference:** Factory Method is about creating one type of object with variations, while Abstract Factory is about creating entire families of related objects that must work together consistently.

## Key Components

1. **Abstract Factory**: An interface/protocol that declares methods for creating each type of product.
2. **Concrete Factory**: Classes that implement the Abstract Factory, creating specific families of products.
3. **Abstract Products**: Interfaces/protocols for different types of products.
4. **Concrete Products**: Actual implementations of the abstract products.
5. **Client**: Uses the factory to create products without knowing the concrete classes.

## Implementation in Swift/iOS

```swift
// Abstract Products
protocol Button {
    func render()
}

protocol Label {
    func display()
}

// Concrete Products - Light Theme
class LightButton: Button {
    func render() {
        print("Rendering light button")
    }
}

class LightLabel: Label {
    func display() {
        print("Displaying light label")
    }
}

// Concrete Products - Dark Theme
class DarkButton: Button {
    func render() {
        print("Rendering dark button")
    }
}

class DarkLabel: Label {
    func display() {
        print("Displaying dark label")
    }
}

// Abstract Factory
protocol UIThemeFactory {
    func createButton() -> Button
    func createLabel() -> Label
}

// Concrete Factories
class LightThemeFactory: UIThemeFactory {
    func createButton() -> Button {
        return LightButton()
    }
    
    func createLabel() -> Label {
        return LightLabel()
    }
}

class DarkThemeFactory: UIThemeFactory {
    func createButton() -> Button {
        return DarkButton()
    }
    
    func createLabel() -> Label {
        return DarkLabel()
    }
}
```

## Where to Use Abstract Factory Pattern in iOS Development

### 1. UI Theme Systems
Creating consistent UI components for different themes:

```swift
enum ThemeType {
    case light
    case dark
}

class ThemeManager {
    static func createThemeFactory(type: ThemeType) -> UIThemeFactory {
        switch type {
        case .light:
            return LightThemeFactory()
        case .dark:
            return DarkThemeFactory()
        }
    }
}

// Usage
let factory = ThemeManager.createThemeFactory(type: .dark)
let button = factory.createButton()
let label = factory.createLabel()
```

### 2. Cross-Platform UI Components
Different implementations for iOS and iPadOS:

```swift
protocol PlatformFactory {
    func createAlertController() -> AlertControllerProtocol
    func createTableView() -> TableViewProtocol
}

class iOSFactory: PlatformFactory {
    func createAlertController() -> AlertControllerProtocol {
        return iOSAlertController()
    }
    
    func createTableView() -> TableViewProtocol {
        return iOSTableView()
    }
}

class iPadOSFactory: PlatformFactory {
    func createAlertController() -> AlertControllerProtocol {
        return iPadOSAlertController()
    }
    
    func createTableView() -> TableViewProtocol {
        return iPadOSTableView()
    }
}
```

### 3. Database Layer Abstraction
Different database implementations with consistent interfaces:

```swift
protocol DatabaseFactory {
    func createConnection() -> DatabaseConnection
    func createQueryBuilder() -> QueryBuilder
    func createMigrationManager() -> MigrationManager
}

class SQLiteFactory: DatabaseFactory {
    func createConnection() -> DatabaseConnection {
        return SQLiteConnection()
    }
    
    func createQueryBuilder() -> QueryBuilder {
        return SQLiteQueryBuilder()
    }
    
    func createMigrationManager() -> MigrationManager {
        return SQLiteMigrationManager()
    }
}

class CoreDataFactory: DatabaseFactory {
    func createConnection() -> DatabaseConnection {
        return CoreDataConnection()
    }
    
    func createQueryBuilder() -> QueryBuilder {
        return CoreDataQueryBuilder()
    }
    
    func createMigrationManager() -> MigrationManager {
        return CoreDataMigrationManager()
    }
}
```

### 4. API Client Families
Different API versions or environments:

```swift
protocol APIFactory {
    func createAuthClient() -> AuthClient
    func createDataClient() -> DataClient
    func createImageClient() -> ImageClient
}

class ProductionAPIFactory: APIFactory {
    func createAuthClient() -> AuthClient {
        return ProductionAuthClient()
    }
    
    func createDataClient() -> DataClient {
        return ProductionDataClient()
    }
    
    func createImageClient() -> ImageClient {
        return ProductionImageClient()
    }
}

class StagingAPIFactory: APIFactory {
    func createAuthClient() -> AuthClient {
        return StagingAuthClient()
    }
    
    func createDataClient() -> DataClient {
        return StagingDataClient()
    }
    
    func createImageClient() -> ImageClient {
        return StagingImageClient()
    }
}
```

## Benefits in iOS Development

1. **Consistency**: Ensures that related objects are compatible and work together.
2. **Isolation**: Isolates concrete classes from the client code.
3. **Easy Extension**: Adding new product families is straightforward.
4. **Runtime Flexibility**: Can switch entire families of products at runtime.
5. **Testability**: Easy to mock entire families of objects for testing.

## When to Use Abstract Factory Pattern

- When your system needs to create multiple families of related products
- When you want to ensure that products from one family are compatible with each other
- When you need to hide product implementation details from clients
- When you want to provide a library of products without exposing implementation
- When different product families need to work together consistently

## Common Anti-patterns to Avoid

1. **Over-Engineering**: Don't use Abstract Factory for simple cases where Factory Method suffices.
2. **Too Many Products**: Avoid factories with too many product creation methods.
3. **Tight Coupling**: Don't make factories depend on specific implementations.
4. **Complex Hierarchies**: Keep the product family structure simple and logical.

## Real-world iOS Examples

1. **UIKit Theming**: Creating consistent UI components across different themes (light/dark mode).
2. **Core Data vs SQLite**: Providing different persistence implementations while maintaining the same interface.
3. **Network Stacks**: Different network implementations (Alamofire, URLSession) with consistent interfaces.
4. **Dependency Injection Containers**: Creating families of services for different environments (dev/staging/prod).

## Choosing Between Factory Method and Abstract Factory

- **Use Factory Method when:**
  - You need to create different variants of a single product
  - The creation logic is simple
  - You want subclasses to decide which product to create

- **Use Abstract Factory when:**
  - You need to create families of related products
  - Products must be compatible within a family
  - You need to switch entire product families at runtime
  - The creation involves multiple related objects

The Abstract Factory Pattern is particularly powerful in iOS for managing complex UI systems, cross-platform compatibility, and ensuring consistency across related components. It's commonly used in large-scale apps where you need to maintain different implementations (themes, platforms, environments) while keeping the client code clean and decoupled.