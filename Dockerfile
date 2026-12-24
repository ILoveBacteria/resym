FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive
ENV PYTHON=python3

RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    clang-12 \
    cmake \
    libclang-12-dev \
    libclang-common-12-dev \
    libprotobuf-dev \
    llvm-12-dev \
    nlohmann-json3-dev \
    protobuf-compiler \
    python3 \
    python3-pip \
    && rm -rf /var/lib/apt/lists/*

RUN python3 -m pip install --no-cache-dir \
    "pyelftools>=0.33" \
    "tqdm>=4.70.2"

WORKDIR /home/ReSym

COPY process_data/ /home/ReSym/process_data/
COPY clang-parser/ /home/ReSym/clang-parser/

RUN cmake -S /home/ReSym/clang-parser \
    -B /home/ReSym/clang-parser/build \
    -DLLVM_DIR=/usr/lib/llvm-12/lib/cmake/llvm \
    -DClang_DIR=/usr/lib/llvm-12/lib/cmake/clang \
    && cmake --build /home/ReSym/clang-parser/build --parallel 2

WORKDIR /home/ReSym/process_data

CMD ["bash", "process_data.sh", "/home/data", "--field"]
