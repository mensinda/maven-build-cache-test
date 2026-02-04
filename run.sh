#!/bin/bash

cd "$(dirname "$0")"

rm -rf .m2-home
mkdir .m2-home

exec_mvn() {
    echo -e '\n\n\n'
    echo "Running: mvn $*"
    ./mvnw -Dmaven.repo.local=$PWD/.m2-home/repository "$@"
}

exec_mvn dependency:go-offline -Dsilent=true --no-transfer-progress

exec_mvn clean compile
exec_mvn clean verify
#exec_mvn clean install

tree .m2-home/build-cache/v1.1

CACHE_DIR=$(find .m2-home/build-cache -name local -type d | head -1)
ls -lA --group-directories-first $CACHE_DIR

echo -e "\n\nChecking JARs in cache dir:"
for i in $CACHE_DIR/*.jar; do
    file $i
done

echo -e "\n\nChecking JARs in target dir:"
for i in target/*.jar; do
    file $i
done
