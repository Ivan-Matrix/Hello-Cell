@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo == Java ==
java java\Hello.java
echo == Go ==
go run go\hello.go
echo == Kotlin ==
call kotlinc kotlin\Hello.kt -include-runtime -d kotlin\hello.jar && java -jar kotlin\hello.jar
echo == TypeScript ==
call npx --yes tsx typescript\hello.ts
pause
