From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wsmancli: build failure
Date: Thu, 21 Apr 2016 15:18:05 +0000
Message-ID: <14872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14872
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[deepfire@andromedae:~]$ nsr /nix/store/pxv4c2ncvz7rf45y8avqjqnnxakmpp5d-wsmancli-2.6.0.drv
these derivations will be built:
  /nix/store/pxv4c2ncvz7rf45y8avqjqnnxakmpp5d-wsmancli-2.6.0.drv
building path(s) ‘/nix/store/l4ggnhx4h9g5lcv02j5s0815jw707dcd-wsmancli-2.6.0’
unpacking sources
unpacking source archive /nix/store/56ildk4z8kmsyh4zla2vx07p53y9czks-v2.6.0.tar.gz
source root is wsmancli-2.6.0
setting SOURCE_DATE_EPOCH to timestamp 1434012604 of file wsmancli-2.6.0/wsmancli.vcproj
patching sources
configuring
aclocal: warning: autoconf input should be named 'configure.ac', not 'configure.in'
Unescaped left brace in regex is deprecated, passed through in regex; marked by <-- HERE in m/\
${ <-- HERE ([^ \t=:+{}]+)}/ at /nix/store/v1ivn0vv083zqbsg8cdscnqrcxpjhsb6-automake-1.15/bin/a
utomake line 3936.
automake: warning: autoconf input should be named 'configure.ac', not 'configure.in'
configure.in:5: warning: AM_INIT_AUTOMAKE: two- and three-arguments forms are deprecated.  For
more info, see:
configure.in:5: http://www.gnu.org/software/automake/manual/automake.html#Modernize-AM_005fINIT
_005fAUTOMAKE-invocation
configure.in:9: installing './compile'
configure.in:14: installing './config.guess'
configure.in:14: installing './config.sub'
configure.in:5: installing './install-sh'
configure.in:5: installing './missing'
examples/Makefile.am: installing './depcomp'
automake: warning: autoconf input should be named 'configure.ac', not 'configure.in'
tests/cunit/Makefile.am:3: warning: 'INCLUDES' is the old name for 'AM_CPPFLAGS' (or '*_CPPFLAG
S')
fixing libtool script ./ltmain.sh
configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/l4ggnhx4h9g
5lcv02j5s0815jw707dcd-wsmancli-2.6.0
checking for a BSD-compatible install... /nix/store/6cfi9xccwnbzr0p28ykflcq6345wnmjv-coreutils-
8.25/bin/install -c
checking whether build environment is sane... yes
checking for a thread-safe mkdir -p... /nix/store/6cfi9xccwnbzr0p28ykflcq6345wnmjv-coreutils-8.
25/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
checking whether to enable maintainer-specific portions of Makefiles... no
checking for style of include used by make... GNU
checking for gcc... gcc
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables...
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether we are using the GNU C compiler... yes
checking whether gcc accepts -g... yes
checking for gcc option to accept ISO C89... none needed
checking whether gcc understands -c and -o together... yes
checking dependency style of gcc... none
checking for library containing strerror... none required
checking for gcc... (cached) gcc
checking whether we are using the GNU C compiler... (cached) yes
checking whether gcc accepts -g... (cached) yes
checking for gcc option to accept ISO C89... (cached) none needed
checking whether gcc understands -c and -o together... (cached) yes
checking dependency style of gcc... (cached) none
checking whether we are using the GNU C++ compiler... yes
checking whether g++ accepts -g... yes
checking dependency style of g++... none
checking for gcc... (cached) gcc
checking whether we are using the GNU C compiler... (cached) yes
checking whether gcc accepts -g... (cached) yes
checking for gcc option to accept ISO C89... (cached) none needed
checking whether gcc understands -c and -o together... (cached) yes
checking dependency style of gcc... (cached) none
checking how to run the C preprocessor... gcc -E
checking for grep that handles long lines and -e... /nix/store/i858sdrml77ma76xwxb68zaacmypr4xf
-gnugrep-2.22/bin/grep
checking for egrep... /nix/store/i858sdrml77ma76xwxb68zaacmypr4xf-gnugrep-2.22/bin/grep -E
checking for ANSI C header files... yes
checking build system type... x86_64-unknown-linux-gnu
checking host system type... x86_64-unknown-linux-gnu
checking how to print strings... printf
checking for a sed that does not truncate output... /nix/store/anjkv5w0pa68z9a60h8bfhjdn7pfffd2
-gnused-4.2.2/bin/sed
checking for fgrep... /nix/store/i858sdrml77ma76xwxb68zaacmypr4xf-gnugrep-2.22/bin/grep -F
checking for ld used by gcc... /nix/store/kz3avmqpq66xi8rfxsj9c9dvfva661s3-gcc-wrapper-5.3.0/bi
n/ld
checking if the linker (/nix/store/kz3avmqpq66xi8rfxsj9c9dvfva661s3-gcc-wrapper-5.3.0/bin/ld) i
s GNU ld... yes
checking for BSD- or MS-compatible name lister (nm)... /nix/store/4bqj6wzfq81lhqysh224lqbsi533c
yin-binutils-2.26-dev/bin/nm -B
checking the name lister (/nix/store/4bqj6wzfq81lhqysh224lqbsi533cyin-binutils-2.26-dev/bin/nm
-B) interface... BSD nm
checking whether ln -s works... yes
checking the maximum length of command line arguments... 1572864
checking how to convert x86_64-unknown-linux-gnu file names to x86_64-unknown-linux-gnu format.
.. func_convert_file_noop
checking how to convert x86_64-unknown-linux-gnu file names to toolchain format... func_convert
_file_noop
checking for /nix/store/kz3avmqpq66xi8rfxsj9c9dvfva661s3-gcc-wrapper-5.3.0/bin/ld option to rel
oad object files... -r
checking for objdump... objdump
checking how to recognize dependent libraries... pass_all
checking for dlltool... no
checking how to associate runtime and link libraries... printf %s\n
checking for ar... ar
checking for archiver @FILE support... @
checking for strip... strip
checking for ranlib... ranlib
checking command to parse /nix/store/4bqj6wzfq81lhqysh224lqbsi533cyin-binutils-2.26-dev/bin/nm
-B output from gcc object... ok
checking for sysroot... no
checking for a working dd... /nix/store/6cfi9xccwnbzr0p28ykflcq6345wnmjv-coreutils-8.25/bin/dd
checking how to truncate binary pipes... /nix/store/6cfi9xccwnbzr0p28ykflcq6345wnmjv-coreutils-
8.25/bin/dd bs=4096 count=1
./configure: line 8766: /usr/bin/file: No such file or directory
checking for mt... no
checking if : is a manifest tool... no
checking for sys/types.h... yes
checking for sys/stat.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for memory.h... yes
checking for strings.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for unistd.h... yes
checking for dlfcn.h... yes
checking for objdir... .libs
checking if gcc supports -fno-rtti -fno-exceptions... no
checking for gcc option to produce PIC... -fPIC -DPIC
checking if gcc PIC flag -fPIC -DPIC works... yes
checking if gcc static flag -static works... no
checking if gcc supports -c -o file.o... yes
checking if gcc supports -c -o file.o... (cached) yes
checking whether the gcc linker (/nix/store/kz3avmqpq66xi8rfxsj9c9dvfva661s3-gcc-wrapper-5.3.0/
bin/ld) supports shared libraries... yes
checking whether -lc should be explicitly linked in... no
checking dynamic linker characteristics... GNU/Linux ld.so
checking how to hardcode library paths into programs... immediate
checking whether stripping libraries is possible... yes
checking if libtool supports shared libraries... yes
checking whether to build shared libraries... yes
checking whether to build static libraries... no
checking how to run the C++ preprocessor... g++ -E
checking for ld used by g++... /nix/store/kz3avmqpq66xi8rfxsj9c9dvfva661s3-gcc-wrapper-5.3.0/bi
n/ld
checking if the linker (/nix/store/kz3avmqpq66xi8rfxsj9c9dvfva661s3-gcc-wrapper-5.3.0/bin/ld) i
s GNU ld... yes
checking whether the g++ linker (/nix/store/kz3avmqpq66xi8rfxsj9c9dvfva661s3-gcc-wrapper-5.3.0/
bin/ld) supports shared libraries... yes
checking for g++ option to produce PIC... -fPIC -DPIC
checking if g++ PIC flag -fPIC -DPIC works... yes
checking if g++ static flag -static works... no
checking if g++ supports -c -o file.o... yes
checking if g++ supports -c -o file.o... (cached) yes
checking whether the g++ linker (/nix/store/kz3avmqpq66xi8rfxsj9c9dvfva661s3-gcc-wrapper-5.3.0/
bin/ld) supports shared libraries... yes
checking dynamic linker characteristics... (cached) GNU/Linux ld.so
checking how to hardcode library paths into programs... immediate
checking for pkg-config... /nix/store/c2rw8wkyli6d1w8h138pak236cnfy6ax-pkg-config-0.29/bin/pkg-
config
checking pkg-config is at least version 0.9.0... yes
checking for OPENWSMAN... yes
checking CUnit/Basic.h usability... no
checking CUnit/Basic.h presence... no
checking for CUnit/Basic.h... no
checking that generated files are newer than configure... done
configure: creating ./config.status
config.status: creating wsmancli.spec
config.status: creating Makefile
config.status: creating src/Makefile
config.status: creating examples/Makefile
config.status: creating examples/cpp/Makefile
config.status: creating tests/Makefile
config.status: creating tests/interop/Makefile
config.status: creating tests/cunit/Makefile
config.status: creating man/Makefile
config.status: creating config.h
config.status: executing depfiles commands
config.status: executing libtool commands
building
make flags: SHELL=/nix/store/fpnf809d1dzq4dy0m7clbgn97fm3xxyd-bash-4.3-p42/bin/bash
make  all-recursive
make[1]: Entering directory '/tmp/nix-build-wsmancli-2.6.0.drv-0/wsmancli-2.6.0'
Making all in src
make[2]: Entering directory '/tmp/nix-build-wsmancli-2.6.0.drv-0/wsmancli-2.6.0/src'
gcc -DHAVE_CONFIG_H -I. -I..    -g -O2      -Wall -Wstrict-prototypes -Wmissing-declaration
s       -Wmissing-prototypes -Wnested-externs -Wpointer-arith                 -Wunused
-Werror -I/nix/store/wmm5nwbx87y4b65x2p36sj70vynmzpdb-openwsman-2.6.0/include/openwsman -DPACKA
GE_BUILDTS=\"201604211507\" -c -o wsman.o wsman.c
/nix/store/fpnf809d1dzq4dy0m7clbgn97fm3xxyd-bash-4.3-p42/bin/bash ../libtool  --tag=CC   --mode
=link gcc -g -O2        -Wall -Wstrict-prototypes -Wmissing-declarations        Wmissing-prototypes -Wnested-externs -Wpointer-arith                 -Wunused -Werror -I/nix/st
ore/wmm5nwbx87y4b65x2p36sj70vynmzpdb-openwsman-2.6.0/include/openwsman -DPACKAGE_BUILDTS=\"2016
04211507\"   -o wsman wsman.o -L/nix/store/wmm5nwbx87y4b65x2p36sj70vynmzpdb-openwsman-2.6.0/lib
64 -lwsman -lwsman_client -lwsman_curl_client_transport -lwsman_curl_client_transport
libtool: link: gcc -g -O2 -Wall -Wstrict-prototypes -Wmissing-declarations -Wmissing-prototypes
 -Wnested-externs -Wpointer-arith -Wunused -Werror -I/nix/store/wmm5nwbx87y4b65x2p36sj70vynmzpd
b-openwsman-2.6.0/include/openwsman -DPACKAGE_BUILDTS=\"201604211507\" -o wsman wsman.o  -L/nix
/store/wmm5nwbx87y4b65x2p36sj70vynmzpdb-openwsman-2.6.0/lib64 -lwsman -lwsman_client -lwsman_cu
rl_client_transport
/nix/store/4bqj6wzfq81lhqysh224lqbsi533cyin-binutils-2.26-dev/bin/ld: warning: libssl.so.1.0.0,
 needed by /nix/store/wmm5nwbx87y4b65x2p36sj70vynmzpdb-openwsman-2.6.0/lib64/libwsman_curl_clie
nt_transport.so, not found (try using -rpath or -rpath-link)
/nix/store/4bqj6wzfq81lhqysh224lqbsi533cyin-binutils-2.26-dev/bin/ld: warning: libcrypto.so.1.0
.0, needed by /nix/store/wmm5nwbx87y4b65x2p36sj70vynmzpdb-openwsman-2.6.0/lib64/libwsman_curl_c
lient_transport.so, not found (try using -rpath or -rpath-link)
/nix/store/bdv0dy3kn36sp8wjj75ix9ikwi5qyi81-libssh2-1.7.0/lib/libssh2.so.1: undefined reference
 to `DSA_free'
/nix/store/bdv0dy3kn36sp8wjj75ix9ikwi5qyi81-libssh2-1.7.0/lib/libssh2.so.1: undefined reference
 to `BIO_new_mem_buf'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `SSL_connect'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `X509_check_issued'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `SSL_CTX_set_srp_password'
/nix/store/bdv0dy3kn36sp8wjj75ix9ikwi5qyi81-libssh2-1.7.0/lib/libssh2.so.1: undefined reference
 to `EVP_DigestInit'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `BIO_free'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `BIO_s_mem'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `UI_method_get_reader'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `UI_get_string_type'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `sk_pop_free'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `BIO_ctrl'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `DES_set_odd_parity'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `UI_get0_user_data'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `BN_num_bits'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `ENGINE_get_next'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `PEM_read_X509'
/nix/store/bdv0dy3kn36sp8wjj75ix9ikwi5qyi81-libssh2-1.7.0/lib/libssh2.so.1: undefined reference
 to `HMAC_CTX_init'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `MD4_Update'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `ASN1_STRING_to_UTF8'
/nix/store/bdv0dy3kn36sp8wjj75ix9ikwi5qyi81-libssh2-1.7.0/lib/libssh2.so.1: undefined reference
 to `DSA_new'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `GENERAL_NAMES_free'
/nix/store/bdv0dy3kn36sp8wjj75ix9ikwi5qyi81-libssh2-1.7.0/lib/libssh2.so.1: undefined reference
 to `ENGINE_register_all_complete'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `PKCS12_free'
/nix/store/bdv0dy3kn36sp8wjj75ix9ikwi5qyi81-libssh2-1.7.0/lib/libssh2.so.1: undefined reference
 to `EVP_aes_192_cbc'
/nix/store/bdv0dy3kn36sp8wjj75ix9ikwi5qyi81-libssh2-1.7.0/lib/libssh2.so.1: undefined reference
 to `OpenSSL_add_all_ciphers'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `SSL_get1_session'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `SSL_set_session'
/nix/store/bdv0dy3kn36sp8wjj75ix9ikwi5qyi81-libssh2-1.7.0/lib/libssh2.so.1: undefined reference
 to `EVP_CIPHER_CTX_init'
/nix/store/wmm5nwbx87y4b65x2p36sj70vynmzpdb-openwsman-2.6.0/lib64/libwsman_curl_client_transpor
t.so: undefined reference to `SSL_CTX_set_cert_verify_callback'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `ASN1_STRING_length'
/nix/store/bdv0dy3kn36sp8wjj75ix9ikwi5qyi81-libssh2-1.7.0/lib/libssh2.so.1: undefined reference
 to `EVP_aes_128_ecb'
/nix/store/bdv0dy3kn36sp8wjj75ix9ikwi5qyi81-libssh2-1.7.0/lib/libssh2.so.1: undefined reference
 to `RSA_verify'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `ENGINE_get_first'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `UI_OpenSSL'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `UI_method_get_closer'
/nix/store/bdv0dy3kn36sp8wjj75ix9ikwi5qyi81-libssh2-1.7.0/lib/libssh2.so.1: undefined reference
 to `EVP_CIPHER_CTX_get_app_data'
/nix/store/bdv0dy3kn36sp8wjj75ix9ikwi5qyi81-libssh2-1.7.0/lib/libssh2.so.1: undefined reference
 to `EVP_sha256'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `OPENSSL_add_all_algorithms_noconf'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `OPENSSL_load_builtin_modules'
/nix/store/bdv0dy3kn36sp8wjj75ix9ikwi5qyi81-libssh2-1.7.0/lib/libssh2.so.1: undefined reference
 to `EVP_aes_192_ctr'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `X509_NAME_get_index_by_NID'
/nix/store/wmm5nwbx87y4b65x2p36sj70vynmzpdb-openwsman-2.6.0/lib64/libwsman_curl_client_transpor
t.so: undefined reference to `SSL_CTX_set_verify'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `UI_method_set_writer'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `SSL_SESSION_free'
/nix/store/bdv0dy3kn36sp8wjj75ix9ikwi5qyi81-libssh2-1.7.0/lib/libssh2.so.1: undefined reference
 to `EVP_get_cipherbyname'
/nix/store/bdv0dy3kn36sp8wjj75ix9ikwi5qyi81-libssh2-1.7.0/lib/libssh2.so.1: undefined reference
 to `EVP_aes_128_ctr'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `RAND_load_file'
/nix/store/bdv0dy3kn36sp8wjj75ix9ikwi5qyi81-libssh2-1.7.0/lib/libssh2.so.1: undefined reference
 to `PEM_read_bio_PrivateKey'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `MD5_Init'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `sk_value'
/nix/store/bdv0dy3kn36sp8wjj75ix9ikwi5qyi81-libssh2-1.7.0/lib/libssh2.so.1: undefined reference
 to `RSA_size'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `SSL_ctrl'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `SSL_load_error_strings'
/nix/store/bdv0dy3kn36sp8wjj75ix9ikwi5qyi81-libssh2-1.7.0/lib/libssh2.so.1: undefined reference
 to `HMAC_Update'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `UI_method_get_opener'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `SSL_peek'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `MD5_Final'
/nix/store/bdv0dy3kn36sp8wjj75ix9ikwi5qyi81-libssh2-1.7.0/lib/libssh2.so.1: undefined reference
 to `EVP_bf_cbc'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `UI_method_set_closer'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `CRYPTO_malloc'
/nix/store/bdv0dy3kn36sp8wjj75ix9ikwi5qyi81-libssh2-1.7.0/lib/libssh2.so.1: undefined reference
 to `RSA_sign'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `X509_STORE_set_flags'
/nix/store/bdv0dy3kn36sp8wjj75ix9ikwi5qyi81-libssh2-1.7.0/lib/libssh2.so.1: undefined reference
 to `EVP_aes_256_ecb'
/nix/store/bdv0dy3kn36sp8wjj75ix9ikwi5qyi81-libssh2-1.7.0/lib/libssh2.so.1: undefined reference
 to `BN_set_word'
/nix/store/bdv0dy3kn36sp8wjj75ix9ikwi5qyi81-libssh2-1.7.0/lib/libssh2.so.1: undefined reference
 to `BN_bn2bin'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `PKCS12_PBE_add'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `SSL_CTX_check_private_key'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `SSL_CTX_use_certificate_chain_file'
/nix/store/bdv0dy3kn36sp8wjj75ix9ikwi5qyi81-libssh2-1.7.0/lib/libssh2.so.1: undefined reference
 to `BN_CTX_free'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `OCSP_BASICRESP_free'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `SSL_get_peer_certificate'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `BIO_new'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `X509_get_subject_name'
/nix/store/bdv0dy3kn36sp8wjj75ix9ikwi5qyi81-libssh2-1.7.0/lib/libssh2.so.1: undefined reference
 to `HMAC_Final'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `SSL_free'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `OCSP_RESPONSE_free'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `ERR_clear_error'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `X509_NAME_get_entry'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `d2i_PKCS12_fp'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `SHA256_Init'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `CONF_modules_free'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `OCSP_basic_verify'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `ENGINE_cleanup'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `BIO_puts'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `i2t_ASN1_OBJECT'
/nix/store/bdv0dy3kn36sp8wjj75ix9ikwi5qyi81-libssh2-1.7.0/lib/libssh2.so.1: undefined reference
 to `PEM_read_bio_RSAPrivateKey'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `SSL_CTX_set_alpn_protos'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `SSL_CTX_add_client_CA'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `SSL_get_certificate'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `RAND_egd'
/nix/store/bdv0dy3kn36sp8wjj75ix9ikwi5qyi81-libssh2-1.7.0/lib/libssh2.so.1: undefined reference
 to `BN_rand'
/nix/store/bdv0dy3kn36sp8wjj75ix9ikwi5qyi81-libssh2-1.7.0/lib/libssh2.so.1: undefined reference
 to `EVP_ripemd160'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `SSL_CTX_set_default_passwd_cb_userdata'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `CRYPTO_free'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `SSLv3_client_method'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `X509_get_ext_d2i'
/nix/store/bdv0dy3kn36sp8wjj75ix9ikwi5qyi81-libssh2-1.7.0/lib/libssh2.so.1: undefined reference
 to `EVP_EncryptInit'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `ERR_free_strings'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `d2i_OCSP_RESPONSE'
/nix/store/bdv0dy3kn36sp8wjj75ix9ikwi5qyi81-libssh2-1.7.0/lib/libssh2.so.1: undefined reference
 to `EVP_sha512'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `SSL_set_connect_state'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `SSL_CTX_new'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `OCSP_response_status'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `SSL_get_verify_result'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `OCSP_response_status_str'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `X509_load_crl_file'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `UI_create_method'
/nix/store/bdv0dy3kn36sp8wjj75ix9ikwi5qyi81-libssh2-1.7.0/lib/libssh2.so.1: undefined reference
 to `HMAC_Init_ex'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `SSL_read'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `RAND_bytes'
/nix/store/bdv0dy3kn36sp8wjj75ix9ikwi5qyi81-libssh2-1.7.0/lib/libssh2.so.1: undefined reference
 to `DSA_SIG_free'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `SSL_set_fd'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `EVP_cleanup'
/nix/store/bdv0dy3kn36sp8wjj75ix9ikwi5qyi81-libssh2-1.7.0/lib/libssh2.so.1: undefined reference
 to `BN_bin2bn'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `SSL_CTX_use_PrivateKey'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `X509_NAME_print_ex'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `SSL_pending'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `X509_verify_cert_error_string'
/nix/store/bdv0dy3kn36sp8wjj75ix9ikwi5qyi81-libssh2-1.7.0/lib/libssh2.so.1: undefined reference
 to `EVP_aes_192_ecb'
/nix/store/bdv0dy3kn36sp8wjj75ix9ikwi5qyi81-libssh2-1.7.0/lib/libssh2.so.1: undefined reference
 to `EVP_CIPHER_CTX_cleanup'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `SSL_get_current_cipher'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `UI_destroy_method'
/nix/store/bdv0dy3kn36sp8wjj75ix9ikwi5qyi81-libssh2-1.7.0/lib/libssh2.so.1: undefined reference
 to `RSA_new'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `ENGINE_load_private_key'
/nix/store/bdv0dy3kn36sp8wjj75ix9ikwi5qyi81-libssh2-1.7.0/lib/libssh2.so.1: undefined reference
 to `EVP_rc4'
/nix/store/bdv0dy3kn36sp8wjj75ix9ikwi5qyi81-libssh2-1.7.0/lib/libssh2.so.1: undefined reference
 to `EVP_PKEY_get1_DSA'
/nix/store/bdv0dy3kn36sp8wjj75ix9ikwi5qyi81-libssh2-1.7.0/lib/libssh2.so.1: undefined reference
 to `RSA_free'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `X509_LOOKUP_file'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `OCSP_crl_reason_str'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `ENGINE_finish'
/nix/store/bdv0dy3kn36sp8wjj75ix9ikwi5qyi81-libssh2-1.7.0/lib/libssh2.so.1: undefined reference
 to `HMAC_CTX_cleanup'
/nix/store/bdv0dy3kn36sp8wjj75ix9ikwi5qyi81-libssh2-1.7.0/lib/libssh2.so.1: undefined reference
 to `EVP_aes_256_cbc'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `RAND_add'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `SSL_CTX_load_verify_locations'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `SSL_CIPHER_get_name'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `ASN1_STRING_type'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `ENGINE_get_id'
/nix/store/bdv0dy3kn36sp8wjj75ix9ikwi5qyi81-libssh2-1.7.0/lib/libssh2.so.1: undefined reference
 to `BN_new'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `ERR_get_error'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `i2a_ASN1_OBJECT'
/nix/store/bdv0dy3kn36sp8wjj75ix9ikwi5qyi81-libssh2-1.7.0/lib/libssh2.so.1: undefined reference
 to `BN_CTX_new'
/nix/store/bdv0dy3kn36sp8wjj75ix9ikwi5qyi81-libssh2-1.7.0/lib/libssh2.so.1: undefined reference
 to `BN_clear_free'
/nix/store/bdv0dy3kn36sp8wjj75ix9ikwi5qyi81-libssh2-1.7.0/lib/libssh2.so.1: undefined reference
 to `EVP_CIPHER_CTX_set_padding'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `SSLv23_client_method'
/nix/store/bdv0dy3kn36sp8wjj75ix9ikwi5qyi81-libssh2-1.7.0/lib/libssh2.so.1: undefined reference
 to `EVP_CIPHER_CTX_key_length'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `ASN1_INTEGER_get'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `sk_num'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `OCSP_cert_status_str'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `ASN1_STRING_data'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `EVP_PKEY_free'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `SSL_get_privatekey'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `ERR_error_string'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `RAND_file_name'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `ENGINE_ctrl_cmd'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `ERR_peek_error'
/nix/store/bdv0dy3kn36sp8wjj75ix9ikwi5qyi81-libssh2-1.7.0/lib/libssh2.so.1: undefined reference
 to `DSA_do_sign'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `SSL_CTX_use_PrivateKey_file'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `SHA256_Update'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `SSL_library_init'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `OCSP_check_validity'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `UI_method_set_opener'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `SSL_CTX_set_default_passwd_cb'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `SSL_CTX_use_certificate_file'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `X509V3_EXT_print'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `MD5_Update'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `SHA256_Final'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `UI_method_get_writer'
/nix/store/bdv0dy3kn36sp8wjj75ix9ikwi5qyi81-libssh2-1.7.0/lib/libssh2.so.1: undefined reference
 to `EVP_aes_256_ctr'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `X509_get_pubkey'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `SSL_CTX_set_cipher_list'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `BIO_printf'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `SSL_new'
/nix/store/bdv0dy3kn36sp8wjj75ix9ikwi5qyi81-libssh2-1.7.0/lib/libssh2.so.1: undefined reference
 to `EVP_get_digestbyname'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `SSL_CTX_use_certificate'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `X509_get_serialNumber'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `UI_get_input_flags'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `SSL_write'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `OCSP_resp_get0'
/nix/store/bdv0dy3kn36sp8wjj75ix9ikwi5qyi81-libssh2-1.7.0/lib/libssh2.so.1: undefined reference
 to `EVP_PKEY_get1_RSA'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `SSL_CTX_get_cert_store'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `i2d_X509_PUBKEY'
/nix/store/bdv0dy3kn36sp8wjj75ix9ikwi5qyi81-libssh2-1.7.0/lib/libssh2.so.1: undefined reference
 to `EVP_DigestFinal'
/nix/store/bdv0dy3kn36sp8wjj75ix9ikwi5qyi81-libssh2-1.7.0/lib/libssh2.so.1: undefined reference
 to `PEM_read_bio_DSAPrivateKey'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `OCSP_response_get1_basic'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `CRYPTO_cleanup_all_ex_data'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `SSL_CTX_set_msg_callback'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `X509_free'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `sk_pop'
/nix/store/bdv0dy3kn36sp8wjj75ix9ikwi5qyi81-libssh2-1.7.0/lib/libssh2.so.1: undefined reference
 to `EVP_CipherInit'
/nix/store/bdv0dy3kn36sp8wjj75ix9ikwi5qyi81-libssh2-1.7.0/lib/libssh2.so.1: undefined reference
 to `EVP_MD_CTX_init'
/nix/store/bdv0dy3kn36sp8wjj75ix9ikwi5qyi81-libssh2-1.7.0/lib/libssh2.so.1: undefined reference
 to `EVP_Cipher'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `ERR_error_string_n'
/nix/store/bdv0dy3kn36sp8wjj75ix9ikwi5qyi81-libssh2-1.7.0/lib/libssh2.so.1: undefined reference
 to `EVP_CIPHER_CTX_set_app_data'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `DES_set_key'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `SSL_shutdown'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `SSL_CTX_set_srp_username'
/nix/store/wmm5nwbx87y4b65x2p36sj70vynmzpdb-openwsman-2.6.0/lib64/libwsman_curl_client_transpor
t.so: undefined reference to `X509_digest'
/nix/store/bdv0dy3kn36sp8wjj75ix9ikwi5qyi81-libssh2-1.7.0/lib/libssh2.so.1: undefined reference
 to `DSA_do_verify'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `ASN1_TIME_print'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `SSL_version'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `DES_ecb_encrypt'
/nix/store/bdv0dy3kn36sp8wjj75ix9ikwi5qyi81-libssh2-1.7.0/lib/libssh2.so.1: undefined reference
 to `BIO_new_file'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `SSL_get_shutdown'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `ENGINE_set_default'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `SSL_CTX_set_next_proto_select_cb'
/nix/store/bdv0dy3kn36sp8wjj75ix9ikwi5qyi81-libssh2-1.7.0/lib/libssh2.so.1: undefined reference
 to `EVP_EncryptUpdate'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `X509_STORE_add_lookup'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `X509_get_issuer_name'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `OCSP_single_get0_status'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `X509_EXTENSION_get_object'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `RAND_status'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `EVP_PKEY_copy_parameters'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `X509_EXTENSION_get_data'
/nix/store/bdv0dy3kn36sp8wjj75ix9ikwi5qyi81-libssh2-1.7.0/lib/libssh2.so.1: undefined reference
 to `EVP_aes_128_cbc'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `ENGINE_free'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `ENGINE_load_builtin_engines'
/nix/store/bdv0dy3kn36sp8wjj75ix9ikwi5qyi81-libssh2-1.7.0/lib/libssh2.so.1: undefined reference
 to `EVP_des_ede3_cbc'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `MD4_Final'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `SSL_get0_alpn_selected'
/nix/store/bdv0dy3kn36sp8wjj75ix9ikwi5qyi81-libssh2-1.7.0/lib/libssh2.so.1: undefined reference
 to `EVP_md5'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `SSL_CTX_ctrl'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `BN_print'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference t
o `UI_method_set_reader'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference to `MD4_Init'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference to `CONF_modules_load_file'
/nix/store/bdv0dy3kn36sp8wjj75ix9ikwi5qyi81-libssh2-1.7.0/lib/libssh2.so.1: undefined reference to `BN_mod_exp'
/nix/store/bdv0dy3kn36sp8wjj75ix9ikwi5qyi81-libssh2-1.7.0/lib/libssh2.so.1: undefined reference to `EVP_cast5_cbc'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference to `ENGINE_ctrl'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference to `ERR_remove_thread_state'
/nix/store/wmm5nwbx87y4b65x2p36sj70vynmzpdb-openwsman-2.6.0/lib64/libwsman_curl_client_transport.so: undefined reference to `EVP_sha1'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference to `X509_NAME_ENTRY_get_data'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference to `SSL_get_error'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference to `PEM_write_bio_X509'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference to `ENGINE_by_id'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference to `SSL_CTX_free'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference to `OCSP_resp_count'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference to `ENGINE_init'
/nix/store/bdv0dy3kn36sp8wjj75ix9ikwi5qyi81-libssh2-1.7.0/lib/libssh2.so.1: undefined reference to `EVP_DigestUpdate'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference to `PKCS12_parse'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference to `SSLeay'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference to `ASN1_STRING_print'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference to `SSL_get_peer_cert_chain'
/nix/store/16i36755vkxn8m91jpiw5cg3npwa141l-curl-7.47.1/lib/libcurl.so.4: undefined reference to `UI_set_result'
collect2: error: ld returned 1 exit status
Makefile:407: recipe for target 'wsman' failed
make[2]: *** [wsman] Error 1
make[2]: Leaving directory '/tmp/nix-build-wsmancli-2.6.0.drv-0/wsmancli-2.6.0/src'
Makefile:408: recipe for target 'all-recursive' failed
make[1]: *** [all-recursive] Error 1
make[1]: Leaving directory '/tmp/nix-build-wsmancli-2.6.0.drv-0/wsmancli-2.6.0'
Makefile:338: recipe for target 'all' failed
make: *** [all] Error 2
builder for ‘/nix/store/pxv4c2ncvz7rf45y8avqjqnnxakmpp5d-wsmancli-2.6.0.drv’ failed with exit code 2
error: build of ‘/nix/store/pxv4c2ncvz7rf45y8avqjqnnxakmpp5d-wsmancli-2.6.0.drv’ failed
```
- System: NixOS `master`, `f53e097b01e6a75dae2f491ce7722fdced3828a7`
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.09.git.f53e097

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14872
