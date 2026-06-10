#!/bin/bash

DATA_DIR="$(pwd)/data"
LOCAL_DATA_DIR="$(pwd)/local_data"

case "$1" in

  build_generator)
    echo "Building generator image..."
    docker build -t generator ./generator
    ;;

  run_generator)
    echo "Running generator container..."
    mkdir -p "$DATA_DIR"
    docker run --rm -v "$DATA_DIR":/data generator
    echo "Done. File created: data/data.csv"
    ;;

  create_local_data)
    echo "Creating data.csv locally in local_data/..."
    mkdir -p "$LOCAL_DATA_DIR"
    python3 generator/generate.py "$LOCAL_DATA_DIR"
    echo "Done. File created: local_data/data.csv"
    ;;

  build_reporter)
    echo "Building reporter image..."
    docker build -t reporter ./reporter
    ;;

  run_reporter)
    echo "Running reporter container..."
    mkdir -p "$DATA_DIR"
    docker run --rm -v "$DATA_DIR":/data reporter
    echo "Done. File created: data/report.html"
    ;;

  structure)
    echo "Project structure:"
    find . -not -path './.git/*' -not -name '.gitkeep' | sort | sed 's|[^/]*/|  |g'
    ;;

  clear_data)
    echo "Clearing data/..."
    rm -f data/*.csv data/*.html
    echo "Done. data/ folder is now empty."
    ;;

  inside_generator)
    echo "Listing /data inside generator container:"
    mkdir -p "$DATA_DIR"
    docker run --rm -v "$DATA_DIR":/data generator sh -c "ls -la /data"
    ;;

  inside_reporter)
    echo "Listing /data inside reporter container:"
    mkdir -p "$DATA_DIR"
    docker run --rm -v "$DATA_DIR":/data reporter sh -c "ls -la /data"
    ;;

  report_server)
    echo "Starting nginx web server on port 8080..."
    mkdir -p "$DATA_DIR"
    docker run --rm -d \
      --name report_server \
      -v "$DATA_DIR":/usr/share/nginx/html:ro \
      -p 8080:80 \
      nginx:alpine
    echo ""
    echo "Server started."
    echo "To view the report:"
    echo "  - In GitHub Codespaces: open the 'Ports' tab, forward port 8080, then open the URL."
    echo "  - Locally: open http://localhost:8080/report.html in your browser."
    ;;

  *)
    echo "Usage: ./run.sh <command>"
    echo ""
    echo "Commands:"
    echo "  build_generator    Build the generator Docker image"
    echo "  run_generator      Run generator container, creates data/data.csv"
    echo "  create_local_data  Generate data.csv locally in local_data/ (no Docker)"
    echo "  build_reporter     Build the reporter Docker image"
    echo "  run_reporter       Run reporter container, creates data/report.html"
    echo "  structure          Show project file structure"
    echo "  clear_data         Delete all .csv and .html files from data/"
    echo "  inside_generator   List /data contents from inside generator container"
    echo "  inside_reporter    List /data contents from inside reporter container"
    echo "  report_server      Start nginx server on port 8080 to serve report.html"
    ;;
esac
