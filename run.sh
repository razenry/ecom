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

migrations() {
    echo "Running migrations..."
    migrate create -ext sql -dir cmd/migrate/migrations "$@"
}

migrate_up() {
    echo "Running migrations up..."
    go run cmd/migrate/main.go up
}

migrate_down() {
    echo "Running migrations down..."
    go run cmd/migrate/main.go down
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
    migrations|migration)   # <= dua-duanya didukung
        shift
        migrations "$@"
        ;;
    migrate_up)
        migrate_up
        ;;
    migrate_down)
        migrate_down
        ;;
    *)
        echo "Usage: $0 {build|test|run|migrations <name>|migrate_up|migrate_down}"
        exit 1
        ;;
esac
