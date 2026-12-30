FROM vastai/base-image:cuda-12.8.1-auto
LABEL org.opencontainers.image.source="https://github.com/zappurenfuro/town-story-blender-vulkan"
ENV DEBIAN_FRONTEND=noninteractive NVIDIA_DRIVER_CAPABILITIES=compute,utility,graphics EGL_PLATFORM=surfaceless

RUN apt-get update && apt-get install -y --no-install-recommends \
    libvulkan1 libegl1 libgl1 libxi6 libxrender1 libxfixes3 libxxf86vm1 \
    libxkbcommon0 libsm6 curl xz-utils ca-certificates \
    && rm -rf /var/lib/apt/lists/*

RUN curl -fLsS --retry 4 https://download.blender.org/release/Blender5.3/blender-5.3.0-linux-x64.tar.xz -o /tmp/blender.tar.xz \
    && echo 'dacb8264197a3f7fda6001285a5a506fc97ee943881261c2c3bd63c882f22e05  /tmp/blender.tar.xz' | sha256sum -c - \
    && mkdir -p /opt/blender-5.3.0 \
    && tar -xJf /tmp/blender.tar.xz --strip-components=1 -C /opt/blender-5.3.0 \
    && rm /tmp/blender.tar.xz \
    && /opt/blender-5.3.0/blender --version > /tmp/blender-version \
    && grep -Fx 'Blender 5.3.0' /tmp/blender-version \
    && rm /tmp/blender-version
