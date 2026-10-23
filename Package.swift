// swift-tools-version:6.0
import PackageDescription

let package = Package(
    name: "MKBeaconXTag",
    platforms: [
        .iOS(.v18)
    ],
    products: [
        .library(
            name: "MKBeaconXTag",
            targets: ["MKBeaconXTag"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/MOKO-iOS-Base-Library/MKBaseBleModule.git", from: "1.1.6"),
        .package(url: "https://github.com/MOKO-iOS-Base-Library/MKBaseModuleLibrary.git", from: "2.2.19"),
        .package(url: "https://github.com/MOKO-iOS-Base-Library/MKCustomUIModule.git", from: "2.1.14"),
        .package(url: "https://github.com/MOKO-iOS-Base-Library/MKBeaconXCustomUI.git", from: "1.0.16"),
    ],
    targets: [
        .target(
            name: "MKBeaconXTag",
            dependencies: [
                "MKBaseBleModule",
                "MKBaseModuleLibrary",
                "MKCustomUIModule",
                "MKBeaconXCustomUI",
            ],
            path: "MKBeaconXTag",
            exclude: [
                "Classes/Vendor/CTMediator",
                "Classes/Vendor/HHTransition",
                "Classes/Vendor/MLInputDodger",
            ],
            sources: ["Classes"],
            resources: [.process("Assets")],
            publicHeadersPath: "Classes/PublicHeaders",
            cSettings: [
                .headerSearchPath("Classes"),
                .headerSearchPath("Classes/ConnectManager"),
                .headerSearchPath("Classes/CTMediator"),
                .headerSearchPath("Classes/SDK"),
                .headerSearchPath("Classes/Target"),
                .headerSearchPath("Classes/Functions/AboutPage/Controller"),
                .headerSearchPath("Classes/Functions/AccelerationPage/Controller"),
                .headerSearchPath("Classes/Functions/AccelerationPage/Model"),
                .headerSearchPath("Classes/Functions/AccelerationPage/View"),
                .headerSearchPath("Classes/Functions/DeviceInfoPage/Controller"),
                .headerSearchPath("Classes/Functions/DeviceInfoPage/Model"),
                .headerSearchPath("Classes/Functions/HallSensorPage/Controller"),
                .headerSearchPath("Classes/Functions/HallSensorPage/Model"),
                .headerSearchPath("Classes/Functions/HallSensorPage/View"),
                .headerSearchPath("Classes/Functions/QuickSwitchPage/Controller"),
                .headerSearchPath("Classes/Functions/QuickSwitchPage/Model"),
                .headerSearchPath("Classes/Functions/RemoteReminderPage/Controller"),
                .headerSearchPath("Classes/Functions/RemoteReminderPage/Model"),
                .headerSearchPath("Classes/Functions/RemoteReminderPage/View"),
                .headerSearchPath("Classes/Functions/ScanPage/Adopter"),
                .headerSearchPath("Classes/Functions/ScanPage/Controller"),
                .headerSearchPath("Classes/Functions/ScanPage/Model"),
                .headerSearchPath("Classes/Functions/ScanPage/View"),
                .headerSearchPath("Classes/Functions/SensorConfigPage/Controller"),
                .headerSearchPath("Classes/Functions/SettingPage/Controller"),
                .headerSearchPath("Classes/Functions/SettingPage/Model"),
                .headerSearchPath("Classes/Functions/SlotConfigPage/Adopter"),
                .headerSearchPath("Classes/Functions/SlotConfigPage/Controller"),
                .headerSearchPath("Classes/Functions/SlotConfigPage/Defines"),
                .headerSearchPath("Classes/Functions/SlotConfigPage/Model"),
                .headerSearchPath("Classes/Functions/SlotConfigPage/View"),
                .headerSearchPath("Classes/Functions/SlotPage/Controller"),
                .headerSearchPath("Classes/Functions/SlotPage/Model"),
                .headerSearchPath("Classes/Functions/StaticHeartbeatPage/Controller"),
                .headerSearchPath("Classes/Functions/StaticHeartbeatPage/Model"),
                .headerSearchPath("Classes/Functions/TabBarPage/Controller"),
                .headerSearchPath("Classes/Functions/UpdatePage/Controller"),
                .headerSearchPath("Classes/Functions/UpdatePage/Model"),
                .headerSearchPath("Classes/Vendor/CTMediator"),
                .headerSearchPath("Classes/Vendor/HHTransition"),
                .headerSearchPath("Classes/Vendor/MLInputDodger"),
            ],
            linkerSettings: [
                .linkedFramework("UIKit"),
                .linkedFramework("CoreBluetooth"),
            ]
        )
    ]
)
