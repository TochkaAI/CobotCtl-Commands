import qbs
import qbs.FileInfo
import QbsUtl

Product {
    name: "CobotCtl"
    targetName: "cobotctl"
    condition: true

    Properties {
        name: "Commands"
        targetName: "commands"
        condition: project.isCobotCtlProject === true
    }

    type: "staticlibrary"

    Depends { name: "cpp" }
    Depends { name: "PProto" }
    Depends { name: "RapidJson" }
    Depends { name: "SharedLib" }
    Depends { name: "Qt"; submodules: ["core", "network"] }

    cpp.defines: project.cppDefines;
    cpp.cxxFlags: project.cxxFlags
    cpp.cxxLanguageVersion: project.cxxLanguageVersion

    cpp.includePaths: ["."]

    files: [
        "cobot_coord.cpp",
        "cobot_coord.h",
        "cobot_pose.cpp",
        "cobot_pose.h",
        "commands.cpp",
        "commands.h",
        "error.h",
    ]

    Export {
        Depends { name: "cpp" }
        cpp.includePaths: [
            FileInfo.joinPaths(exportingProduct.sourceDirectory, "."),
            FileInfo.joinPaths(exportingProduct.sourceDirectory, ".."),
        ]
    }

} // Product

