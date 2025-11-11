#!/bin/bash
case "$1" in
  build)
    echo "🔧 Building project..."
    cmake -S . -B build -DCMAKE_EXPORT_COMPILE_COMMANDS=ON -DCMAKE_BUILD_TYPE=Debug
    cd build 
    make Project
    echo "✅ Build complete."
    ;;

  run)
    echo "🚀 Running $EXECUTABLE_NAME..."
    if [ ! -f "./build/Project" ]; then
    	cmake -S . -B build -DCMAKE_EXPORT_COMPILE_COMMANDS=ON -DCMAKE_BUILD_TYPE=Debug
    	cd build 
    	make Project
	cd ..
    fi
    "./build/Project"
    ;;

  tests)
    echo "🧪 Running tests..."
    if [ ! -f "./build/test" ]; then
      cmake -S . -B build -DCMAKE_EXPORT_COMPILE_COMMANDS=ON -DCMAKE_BUILD_TYPE=Debug
      cd build
      make tests
      cd ..
    fi
    "./build/tests"
    ;;
  clean)
    rm -rf build
    ;;
esac
