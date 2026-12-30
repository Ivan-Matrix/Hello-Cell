#!/usr/bin/env bash
# 一键运行四个程序；某个语言没装或出错，不影响其它语言
cd "$(dirname "$0")"

echo "== Java =="
java java/Hello.java

echo "== Go =="
go run go/hello.go

echo "== Kotlin =="
kotlinc kotlin/Hello.kt -include-runtime -d kotlin/hello.jar && java -jar kotlin/hello.jar

echo "== TypeScript =="
npx --yes tsx typescript/hello.ts
