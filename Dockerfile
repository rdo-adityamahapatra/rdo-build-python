FROM rockylinux/rockylinux:9.5

RUN dnf update -y && \
    dnf -y groupinstall "Development Tools" && \
    dnf install -y \
    gcc gcc-c++ make cmake git wget \
    openssl-devel bzip2-devel libffi-devel \
    xz-devel tk-devel sqlite-devel \
    ncurses-devel readline-devel \
    libuuid-devel && \
    dnf clean all && \
    rm -rf /var/cache/dnf

WORKDIR /tmp

RUN wget https://www.python.org/ftp/python/3.9.13/Python-3.9.13.tgz && \
    tar -xvzf Python-3.9.13.tgz && \
    cd Python-3.9.13 && \
    LDFLAGS="-Wl,-rpath='\$\$ORIGIN/../lib'" \
    ./configure \
    --prefix=/opt/python/3.9.13/ \
    --enable-optimizations \
    --with-lto \
    --with-computed-gotos \
    --with-system-ffi \
    --enable-shared \
    --enable-loadable-sqlite-extensions \
    --with-pydebug \
    --with-ensurepip=install && \
    make -j "$(grep -c ^processor /proc/cpuinfo)" && \
    make test TESTOPTS="-j $(grep -c ^processor /proc/cpuinfo) -x test_urllib2net -x test_urllibnet" && \
    make altinstall && \
    echo "/opt/python/3.9.13/lib" > /etc/ld.so.conf.d/python3.9.conf && \
    ldconfig && \
    rm -rf /tmp/Python-3.9.13.tgz /tmp/Python-3.9.13

RUN /opt/python/3.9.13/bin/python3.9 -m pip install --upgrade pip setuptools wheel && \
    /opt/python/3.9.13/bin/python3.9 -m pip install poetry uv 'httpx[cli]'

# Copy and run script to fix shebangs for portability
COPY scripts/create-portable-wrappers.sh /tmp/create-portable-wrappers.sh
RUN chmod +x /tmp/create-portable-wrappers.sh && \
    /tmp/create-portable-wrappers.sh /opt/python/3.9.13/bin && \
    rm /tmp/create-portable-wrappers.sh
