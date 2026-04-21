using BinaryBuilder

name = "llhttp"
version = v"9.3.1"

sources = [
    ArchiveSource(
        "https://github.com/nodejs/llhttp/archive/refs/tags/release/v$(version).tar.gz",
        "c14a93f287d3dbd6580d08af968294f8bcc61e1e1e3c34301549d00f3cf09365",
    ),
]

script = raw"""
cd $WORKSPACE/srcdir/llhttp-release-v9.3.1

mkdir -p $prefix/include $prefix/lib

$CC -fPIC -O2 -Iinclude -c src/api.c -o api.o
$CC -fPIC -O2 -Iinclude -c src/http.c -o http.o
$CC -fPIC -O2 -Iinclude -c src/llhttp.c -o llhttp.o
$CC -shared -o libllhttp.$dlext api.o http.o llhttp.o

install -m 644 include/llhttp.h $prefix/include/llhttp.h
install -m 755 libllhttp.$dlext $prefix/lib/libllhttp.$dlext
"""

platforms = supported_platforms()
products = [
    LibraryProduct("libllhttp", :libllhttp),
]

dependencies = Dependency[]

build_tarballs(ARGS, name, version, sources, script, platforms, products, dependencies)
