#!/bin/sh

build() {
    echo "Building..."
    go build -o bin/ecom cmd/main.go
}

test_project() {
    echo "Running tests..."
    go test -v ./...
}

run() {
    build
    echo "Running app..."
    ./bin/ecom
}

case "$1" in
    build)
        build
        ;;
    test)
        test_project
        ;;
    run)
        run
        ;;
    *)
        echo "Usage: $0 {build|test|run}"
        exit 1
        ;;
esac
