FROM deathwalker66/alpine-gcc AS builder

### [ ENV ]
ENV \
### Path
    PATH=/usr/local/bin:$PATH \
### Lenguage
    LANG=C.UTF-8 \
### Version
    PYTHON_VERSION=3.14.4 \
    PYTHON_PIP_VERSION=26.1 \
### Fetch Packages
    FETCH_DEPS=" \
		xz \
    " \
### Building Packages
    PYTHON_BUILD_PACKAGES=" \
    bzip2-dev \
    coreutils \
    dpkg-dev \
    dpkg \
    expat-dev \
    findutils \
    gcc \
    gdbm-dev \
    libc-dev \
    libffi-dev \
    libnsl-dev \
    libtirpc-dev \
    make \
    ncurses-dev \
    openssl-dev \
    pax-utils \
    readline-dev \
    sqlite-dev \
    tcl-dev \
    tk \
    tk-dev \
    util-linux-dev \
    xz-dev \
    zlib-dev \
    "

### [ RUN ]
### [!]: Replace \ + && with ;\
RUN set -eux ;\  
### Install Fetch Packages
    apk add --no-cache $FETCH_DEPS ;\
### Download Python Sources
    cd /tmp ;\
    wget -O python.tar.xz "https://www.python.org/ftp/python/$PYTHON_VERSION/Python-$PYTHON_VERSION.tar.xz" ;\
### UnTAR Python Sources
    mkdir -p /usr/src/python ;\
    tar -xJC /usr/src/python --strip-components=1 -f python.tar.xz ;\
### Install Building Packages
    apk add --no-cache $PYTHON_BUILD_PACKAGES ;\
### Remove Fetch Packages
    #apk del .fetch-deps ;\
### ./CONFIGURE
    cd /usr/src/python ;\
    gnuArch="$(dpkg-architecture --query DEB_BUILD_GNU_TYPE)" ;\
    ./configure \
              --build="$gnuArch" \
              --enable-loadable-sqlite-extensions \
              --enable-shared \
              --with-system-expat \
              --with-system-ffi \
              --without-ensurepip ;\
### MAKE !!!
    make -j "$(nproc)" EXTRA_CFLAGS="-DTHREAD_STACK_SIZE=0x100000" ;\
### INSTALL
    make install ;\
### Delete Files to to Reduce Container Size
    find /usr/local -type f -executable -not \( -name '*tkinter*' \) -exec scanelf --needed --nobanner --format '%n#p' '{}' ';' \
      | tr ',' '\n' \
      | sort -u \
      | awk 'system("[ -e /usr/local/lib/" $1 " ]") == 0 { next } { print "so:" $1 }' \
      | xargs -rt apk add --no-cache --virtual .python-rundeps ;\
### Delete Binary "duplicates"
    find /usr/local -depth \
      \( \
        \( -type d -a \( -name test -o -name tests \) \) \
        -o \
        \( -type f -a \( -name '*.pyc' -o -name '*.pyo' \) \) \
      \) -exec rm -rf '{}' + ;\
### Show Version
    python3 --version ;\
### Make some Useful Symlinks that are Expected to Exist
    cd /usr/local/bin ;\
    ln -s idle3 idle ;\
    ln -s pydoc3 pydoc ;\
    ln -s python3 python ;\
    ln -s python3-config python-config ;\
### Install PIP
    cd /tmp ;\
    wget -O get-pip.py 'https://bootstrap.pypa.io/get-pip.py'; \
    python get-pip.py \
        --disable-pip-version-check \
        --no-cache-dir \
        "pip==$PYTHON_PIP_VERSION" \
        ; \
### Show Version
        pip --version; \
### Delete Binary "duplicates"
        find /usr/local -depth \
          \( \
            \( -type d -a \( -name test -o -name tests \) \) \
            -o \
            \( -type f -a \( -name '*.pyc' -o -name '*.pyo' \) \) \
          \) -exec rm -rf '{}' + 


FROM deathwalker66/alpine

LABEL Maintainer="CatDEV <dev.catnet@gmail.com>"

### [ ENV ]
ENV \
### Path
    PATH=/usr/local/bin:$PATH

### COPY
COPY ./PRC/profile /etc/profile
COPY SCP /SCP
COPY --from=builder /usr/local /usr/local

### [ RUN ]
### [!]: Replace \ + && with ;\
RUN set -eux ;\ 
### Set Script Dir
    chmod +x /SCP/* ;\
### Set COM Dir
    chmod -R 777 /COM ;\
### Clean [!]
    /SCP/clean.sh


### [ EXPOSE ]
EXPOSE 22

### [ ENTRYPOINT ]
ENTRYPOINT ["/usr/bin/dumb-init", "--"]

### [ CMD ]
CMD ["/SCP/entrypoint.sh"]
