# Script de configuración para desarrollo
# Digital Wallet - Identity Services

Write-Host "=== Configuración del entorno de desarrollo ===" -ForegroundColor Green

# Configurar JAVA_HOME
$javaHome = "C:\Program Files\Java\jdk-21.0.2"
if (Test-Path $javaHome) {
    $env:JAVA_HOME = $javaHome
    $env:PATH = "$javaHome\bin;$env:PATH"
    Write-Host "✓ JAVA_HOME configurado: $javaHome" -ForegroundColor Green
} else {
    Write-Host "✗ Java no encontrado en $javaHome" -ForegroundColor Red
    exit 1
}

# Verificar Java
try {
    $javaVersion = java -version 2>&1 | Select-String "version"
    Write-Host "✓ Java version: $javaVersion" -ForegroundColor Green
} catch {
    Write-Host "✗ Error al verificar Java" -ForegroundColor Red
    exit 1
}

# Verificar Maven
try {
    $mavenVersion = mvn -version 2>&1 | Select-String "Apache Maven"
    Write-Host "✓ Maven version: $mavenVersion" -ForegroundColor Green
} catch {
    Write-Host "✗ Maven no encontrado. Instalando Maven..." -ForegroundColor Yellow
    # Aquí podrías agregar lógica para instalar Maven automáticamente
}

Write-Host "=== Compilando proyecto ===" -ForegroundColor Blue
mvn clean compile

if ($LASTEXITCODE -eq 0) {
    Write-Host "✓ Proyecto compilado exitosamente" -ForegroundColor Green
} else {
    Write-Host "✗ Error al compilar el proyecto" -ForegroundColor Red
    exit 1
}

Write-Host "=== Configuración completada ===" -ForegroundColor Green
Write-Host "Para ejecutar el proyecto:" -ForegroundColor Yellow
Write-Host "  mvn spring-boot:run" -ForegroundColor Cyan
Write-Host "Para ejecutar con perfil de desarrollo:" -ForegroundColor Yellow
Write-Host "  mvn spring-boot:run -Dspring-boot.run.profiles=dev" -ForegroundColor Cyan
