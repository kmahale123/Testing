#!/bin/bash
set -e

# Configuration - change these to your repo details
GIT_REMOTE_URL="https://github.com/kmahale123/TestRepo.git"
BRANCH="main"  # your branch name

SRC_DIR="src"
COMMIT_MSG="Add source files and Bazel build files"

# Create source folder and files
mkdir -p "$SRC_DIR"

if [ ! -f WORKSPACE ]; then
  touch WORKSPACE
  echo "Created empty WORKSPACE file"
fi

cat > "$SRC_DIR/BUILD" <<EOF
cc_binary(
    name = "Project",
    srcs = ["main.cc"],
    deps = [":mylib"],
)

cc_library(
    name = "mylib",
    hdrs = ["mylib.hh"],
    srcs = ["mylib.cc"],
)
EOF

cat > "$SRC_DIR/mylib.hh" <<EOF
#pragma once

const char* getName() noexcept;
EOF

cat > "$SRC_DIR/mylib.cc" <<EOF
#include "mylib.hh"

const char* getName() noexcept {
    return "Bazel";
}
EOF

cat > "$SRC_DIR/main.cc" <<EOF
#include <iostream>
#include "mylib.hh"

int main() {
    std::cout << "Hello " << getName() << "!" << std::endl;
    return 0;
}
EOF

echo "Workspace and source files are ready."

# Check if we are inside a git repository
if ! git rev-pa
