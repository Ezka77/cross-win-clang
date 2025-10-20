FROM rust:slim AS xwin
RUN cargo install --locked xwin && \
	xwin --accept-license --arch x86_64 splat --include-debug-libs --output /opt/winsdk

FROM ubuntu:25.04 AS builder
RUN apt-get update && apt-get install -y --no-install-recommends \
	clang-19 clang++-19 lld-19 cmake ninja-build \
	&& rm -rf /var/lib/apt/lists/*

COPY --from=xwin /opt/winsdk /opt/winsdk
WORKDIR /work
COPY . .
RUN cmake --preset windows-msvc-x64 && \
	cmake --build --preset windows-msvc-x64 -j$(nproc)

# Runtime
FROM debian:bookworm-slim AS runtime
RUN apt-get update && apt-get install -y --no-install-recommends \
	wine \
	&& rm -rf /var/lib/apt/lists/*

COPY --from=builder /work/build/windows-msvc-x64/HelloWin.exe /app/
WORKDIR /app
CMD ["wine", "./HelloWin.exe"]
