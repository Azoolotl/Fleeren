# Fleeren

A Fabric mod project for Minecraft **1.21.11**.

## Requirements
- JDK 25 to run the current Fabric Loom build plugin (the mod is still compiled for Java 21)
- Internet access on the first build so Gradle can download Minecraft and Fabric dependencies

## Build
Linux/macOS:
```sh
./gradlew build
```

Windows:
```bat
gradlew.bat build
```

The remapped mod JAR is written to `build/libs/` (the `*-sources.jar` is only the source archive).

GitHub Actions also builds the project on every push and pull request and uploads the JARs as a workflow artifact.

## Add your mod code
- Common entry point: `src/main/java/com/azoolotl/fleeren/Fleeren.java`
- Fabric metadata: `src/main/resources/fabric.mod.json`

Update the metadata entrypoint and Gradle dependencies if your source uses additional Fabric modules or third-party libraries.
