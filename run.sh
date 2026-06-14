#!/bin/bash
case "$1" in

  build_generator)
    cd generator && docker build -t fashion-generator . && cd ..
    ;;

  run_generator)
    docker run --rm -v "$(pwd)/data:/data" fashion-generator
    ;;

  create_local_data)
    python3 generator/generate.py local_data
    ;;

  build_reporter)
    cd reporter && docker build -t fashion-reporter . && cd ..
    ;;

  run_reporter)
    docker run --rm -v "$(pwd)/data:/data" fashion-reporter
    ;;

  structure)
    ls -R .
    ;;

  clear_data)
    rm -f data/*.csv data/*.html
    ;;

  inside_generator)
    docker run --rm -v "$(pwd)/data:/data" --entrypoint ls fashion-generator -la /data
    ;;

  inside_reporter)
    docker run --rm -v "$(pwd)/data:/data" --entrypoint ls fashion-reporter -la /data
    ;;

  *)
    echo "Неизвестная команда: $1"
    ;;

esac