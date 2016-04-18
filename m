From: "Miko4" <Miko4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: texlive-core-2014 fails to build
Date: Mon, 18 Apr 2016 21:57:08 +0000
Message-ID: <14807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14807
X-GitHub-Login: Miko4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

texlive-core-2014 fails to build. Build output:
```
./Build --prefix=/nix/store/fxmcf5pcvl5kx2ww9ayhf96gbw94yh0w-texlive-core-2014 --datadir=/nix/store/fxmcf5pcvl5kx2ww9ayhf96gbw94yh0w-texlive-core-2014/share --mandir=/nix/store/fxmcf5pcvl5kx2ww9ayhf96gbw94yh0w-texlive-core-2014/share/man --infodir=/nix/store/fxmcf5pcvl5kx2ww9ayhf96gbw94yh0w-texlive-core-2014/share/info --with-x11 --enable-ipc --with-mktexfmt --enable-shared --disable-native-texlive-build --with-system-zziplib --with-system-libgs --with-system-t1lib --with-system-freetype2 --with-system-freetype=no --disable-ttf2pk --enable-ttf2pk2

+ eval ../configure --prefix=/tmp/nix-build-texlive-core-2014.drv-0/texlive-bin-2014.20140926.35254/inst --datadir=/tmp/nix-build-texlive-core-2014.drv-0/texlive-bin-2014.20140926.35254/inst --disable-missing --enable-largefile --disable-shared --with-xdvi-x-toolkit=xaw --prefix=/nix/store/fxmcf5pcvl5kx2ww9ayhf96gbw94yh0w-texlive-core-2014 --datadir=/nix/store/fxmcf5pcvl5kx2ww9ayhf96gbw94yh0w-texlive-core-2014/share --mandir=/nix/store/fxmcf5pcvl5kx2ww9ayhf96gbw94yh0w-texlive-core-2014/share/man --infodir=/nix/store/fxmcf5pcvl5kx2ww9ayhf96gbw94yh0w-texlive-core-2014/share/info --with-x11 --enable-ipc --with-mktexfmt --enable-shared --disable-native-texlive-build --with-system-zziplib --with-system-libgs --with-system-t1lib --with-system-freetype2 --with-system-freetype=no --disable-ttf2pk --enable-ttf2pk2
+ ../configure --prefix=/tmp/nix-build-texlive-core-2014.drv-0/texlive-bin-2014.20140926.35254/inst --datadir=/tmp/nix-build-texlive-core-2014.drv-0/texlive-bin-2014.20140926.35254/inst --disable-missing --enable-largefile --disable-shared --with-xdvi-x-toolkit=xaw --prefix=/nix/store/fxmcf5pcvl5kx2ww9ayhf96gbw94yh0w-texlive-core-2014 --datadir=/nix/store/fxmcf5pcvl5kx2ww9ayhf96gbw94yh0w-texlive-core-2014/share --mandir=/nix/store/fxmcf5pcvl5kx2ww9ayhf96gbw94yh0w-texlive-core-2014/share/man --infodir=/nix/store/fxmcf5pcvl5kx2ww9ayhf96gbw94yh0w-texlive-core-2014/share/info --with-x11 --enable-ipc --with-mktexfmt --enable-shared --disable-native-texlive-build --with-system-zziplib --with-system-libgs --with-system-t1lib --with-system-freetype2 --with-system-freetype=no --disable-ttf2pk --enable-ttf2pk2
checking build system type... x86_64-unknown-linux-gnu
checking host system type... x86_64-unknown-linux-gnu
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
checking for native WIN32 or MINGW32... no
configure: Assuming `--with-x'
configure: Assuming `--enable-m-tx=yes'
configure: Assuming `--enable-pmx=yes'
configure: Assuming `--enable-ps2eps=yes'
configure: Assuming `--enable-t1utils=yes'
configure: Assuming `--enable-texdoctk=yes'
configure: Assuming `--enable-tpic2pdftex=yes'
configure: Assuming `--enable-vlna=yes'
configure: Assuming `--enable-xindy=no'
configure: Assuming `--with-clisp-runtime=system'
configure: Assuming `--enable-xpdfopen=yes'
configure: Assuming `--enable-web2c=yes'
configure: Assuming `--enable-afm2pl=yes'
configure: Assuming `--enable-bibtex-x=yes'
configure: Assuming `--enable-chktex=yes'
configure: Assuming `--enable-cjkutils=yes'
configure: Assuming `--enable-detex=yes'
configure: Assuming `--enable-devnag=yes'
configure: Assuming `--enable-dtl=yes'
configure: Assuming `--enable-dvi2tty=yes'
configure: Assuming `--enable-dvidvi=yes'
configure: Assuming `--enable-dviljk=yes'
configure: Assuming `--enable-dvipdfm-x=yes'
configure: Assuming `--enable-dvipng=yes'
configure: Assuming `--enable-dvipos=yes'
configure: Assuming `--enable-dvipsk=yes'
configure: Assuming `--enable-dvisvgm=yes'
configure: Assuming `--enable-gsftopk=yes'
configure: Assuming `--enable-lacheck=yes'
configure: Assuming `--enable-lcdf-typetools=yes'
configure: Assuming `--enable-makeindexk=yes'
configure: Assuming `--enable-makejvf=yes'
configure: Assuming `--enable-mendexk=yes'
configure: Assuming `--enable-ps2pkm=yes'
configure: Assuming `--enable-psutils=yes'
configure: Assuming `--enable-seetexk=yes'
configure: Assuming `--enable-tex4htk=yes'
configure: Assuming `--enable-ttfdump=yes'
configure: Assuming `--enable-xdvik=yes'
configure: Assuming `--enable-texlive=yes'
configure: Assuming installed `harfbuzz' headers and library
configure:   ->  installed `graphite2' headers and library
configure:   ->  installed `icu' headers and library
configure: Using installed `icu' headers and library
configure: Assuming `teckit' headers and library from TL tree
configure: Using installed `graphite2' headers and library
configure: Using installed `zziplib' headers and library
configure:   ->  installed `zlib' headers and library
configure: Assuming installed `xpdf' headers and library
configure: Assuming installed `poppler' headers and library
configure: Assuming installed `mpfr' headers and library
configure:   ->  installed `gmp' headers and library
configure: Using installed `gmp' headers and library
configure: Assuming `cairo' headers and library from TL tree
configure: Assuming installed `pixman' headers and library
configure: Assuming installed `potrace' headers and library
configure: Assuming `gd' headers and library from TL tree
configure: Using installed `freetype2' headers and library
configure: Assuming `libpng' headers and library from TL tree
configure: Assuming installed `libpaper' headers and library
configure: Using installed `zlib' headers and library
configure: Assuming `ptexenc' headers and library from TL tree
configure: Assuming `kpathsea' headers and library from TL tree
checking for a BSD-compatible install... /nix/store/6cfi9xccwnbzr0p28ykflcq6345wnmjv-coreutils-8.25/bin/install -c
checking whether build environment is sane... yes
checking for a thread-safe mkdir -p... /nix/store/6cfi9xccwnbzr0p28ykflcq6345wnmjv-coreutils-8.25/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking for style of include used by make... GNU
checking whether make supports nested variables... yes
checking how to print strings... printf
checking for a sed that does not truncate output... /nix/store/anjkv5w0pa68z9a60h8bfhjdn7pfffd2-gnused-4.2.2/bin/sed
checking for grep that handles long lines and -e... /nix/store/i858sdrml77ma76xwxb68zaacmypr4xf-gnugrep-2.22/bin/grep
checking for egrep... /nix/store/i858sdrml77ma76xwxb68zaacmypr4xf-gnugrep-2.22/bin/grep -E
checking for fgrep... /nix/store/i858sdrml77ma76xwxb68zaacmypr4xf-gnugrep-2.22/bin/grep -F
checking for ld used by gcc... /nix/store/kz3avmqpq66xi8rfxsj9c9dvfva661s3-gcc-wrapper-5.3.0/bin/ld
checking if the linker (/nix/store/kz3avmqpq66xi8rfxsj9c9dvfva661s3-gcc-wrapper-5.3.0/bin/ld) is GNU ld... yes
checking for BSD- or MS-compatible name lister (nm)... /nix/store/4bqj6wzfq81lhqysh224lqbsi533cyin-binutils-2.26-dev/bin/nm -B
checking the name lister (/nix/store/4bqj6wzfq81lhqysh224lqbsi533cyin-binutils-2.26-dev/bin/nm -B) interface... BSD nm
checking whether ln -s works... yes
checking the maximum length of command line arguments... 1572864
checking whether the shell understands some XSI constructs... yes
checking whether the shell understands "+="... yes
checking how to convert x86_64-unknown-linux-gnu file names to x86_64-unknown-linux-gnu format... func_convert_file_noop
checking how to convert x86_64-unknown-linux-gnu file names to toolchain format... func_convert_file_noop
checking for /nix/store/kz3avmqpq66xi8rfxsj9c9dvfva661s3-gcc-wrapper-5.3.0/bin/ld option to reload object files... -r
checking for objdump... objdump
checking how to recognize dependent libraries... pass_all
checking for dlltool... no
checking how to associate runtime and link libraries... printf %s\n
checking for ar... ar
checking for archiver @FILE support... @
checking for strip... strip
checking for ranlib... ranlib
checking command to parse /nix/store/4bqj6wzfq81lhqysh224lqbsi533cyin-binutils-2.26-dev/bin/nm -B output from gcc object... ok
checking for sysroot... no
../configure: line 9286: file: command not found
checking for mt... no
checking if : is a manifest tool... no
checking how to run the C preprocessor... gcc -E
checking for ANSI C header files... yes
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
checking how to create a pax tar archive... gnutar
checking dependency style of gcc... gcc3
checking whether to enable maintainer-specific portions of Makefiles... no
checking whether the compiler accepts prototypes... yes
checking what warning flags to pass to the C compiler... -Wimplicit -Wreturn-type
checking for objdir... .libs
checking if gcc supports -fno-rtti -fno-exceptions... no
checking for gcc option to produce PIC... -fPIC -DPIC
checking if gcc PIC flag -fPIC -DPIC works... yes
checking if gcc static flag -static works... no
checking if gcc supports -c -o file.o... yes
checking if gcc supports -c -o file.o... (cached) yes
checking whether the gcc linker (/nix/store/kz3avmqpq66xi8rfxsj9c9dvfva661s3-gcc-wrapper-5.3.0/bin/ld) supports shared libraries... yes
checking whether -lc should be explicitly linked in... no
checking dynamic linker characteristics... GNU/Linux ld.so
checking how to hardcode library paths into programs... immediate
checking whether stripping libraries is possible... yes
checking if libtool supports shared libraries... yes
checking whether to build shared libraries... yes
checking whether to build static libraries... yes
checking for special C compiler options needed for large files... no
checking for _FILE_OFFSET_BITS value needed for large files... no
checking for _LARGEFILE_SOURCE value needed for large files... no
checking for dirent.h that defines DIR... yes
checking for library containing opendir... none required
checking for ANSI C header files... (cached) yes
checking whether closedir returns void... no
checking assert.h usability... yes
checking assert.h presence... yes
checking for assert.h... yes
checking float.h usability... yes
checking float.h presence... yes
checking for float.h... yes
checking limits.h usability... yes
checking limits.h presence... yes
checking for limits.h... yes
checking pwd.h usability... yes
checking pwd.h presence... yes
checking for pwd.h... yes
checking for stdlib.h... (cached) yes
checking sys/param.h usability... yes
checking sys/param.h presence... yes
checking for sys/param.h... yes
checking for putenv... yes
checking for strcasecmp... yes
checking for strtol... yes
checking for strstr... yes
checking for getcwd... yes
checking for getwd... yes
checking for memcmp... yes
checking for memcpy... yes
checking for mkstemp... yes
checking for mktemp... yes
checking for strchr... yes
checking for strrchr... yes
checking for an ANSI C-conforming const... yes
checking for inline... inline
checking for size_t... yes
checking for int64_t... yes
checking for uint64_t... yes
checking for struct stat.st_mtim... yes
checking for X... no
checking whether we are using the GNU C++ compiler... yes
checking whether g++ accepts -g... yes
checking dependency style of g++... gcc3
checking what warning flags to pass to the C++ compiler... -Wreturn-type -Wno-write-strings
checking how to run the C++ preprocessor... g++ -E
checking for ld used by g++... /nix/store/kz3avmqpq66xi8rfxsj9c9dvfva661s3-gcc-wrapper-5.3.0/bin/ld
checking if the linker (/nix/store/kz3avmqpq66xi8rfxsj9c9dvfva661s3-gcc-wrapper-5.3.0/bin/ld) is GNU ld... yes
checking whether the g++ linker (/nix/store/kz3avmqpq66xi8rfxsj9c9dvfva661s3-gcc-wrapper-5.3.0/bin/ld) supports shared libraries... yes
checking for g++ option to produce PIC... -fPIC -DPIC
checking if g++ PIC flag -fPIC -DPIC works... yes
checking if g++ static flag -static works... no
checking if g++ supports -c -o file.o... yes
checking if g++ supports -c -o file.o... (cached) yes
checking whether the g++ linker (/nix/store/kz3avmqpq66xi8rfxsj9c9dvfva661s3-gcc-wrapper-5.3.0/bin/ld) supports shared libraries... yes
checking dynamic linker characteristics... (cached) GNU/Linux ld.so
checking how to hardcode library paths into programs... immediate
checking whether ln -s works... yes
checking for TeX specific libraries to build... texk/kpathsea texk/ptexenc 
checking for pkg-config... pkg-config
checking for freetype-config... freetype-config
checking for icu-config... icu-config
checking requested system `zlib' library... failed
checking requested system `libpaper' library... failed
checking requested system `freetype2' library... failed
checking requested system `potrace' library... failed
checking requested system `pixman' library... failed
checking requested system `gmp' library... failed
checking requested system `mpfr' library... failed
checking requested system `poppler' library... failed
checking requested system `xpdf' library... failed
checking requested system `zziplib' library... failed
checking requested system `graphite2' library... failed
checking requested system `icu' library... failed
checking requested system `harfbuzz' library... failed
configure: error: some requested system libraries failed
+ echo 1
done (exit status 1) Mon Apr 18 21:25:38 UTC 2016
builder for ‘/nix/store/0vz9zr28wn8c00prqff3ccarj97svwvw-texlive-core-2014.drv’ failed with exit code 1
error: build of ‘/nix/store/0vz9zr28wn8c00prqff3ccarj97svwvw-texlive-core-2014.drv’ failed
/home/miko/.nix-profile/bin/nix-shell: failed to build all dependencies
```
That surprises me as the missing libraries are specified to be build inputs to texlive.
### Steps to reproduce

Try to buildtexlive-core-2014 on debian
## Technical details

$ lsb_release -a
No LSB modules are available.
Distributor ID: Debian
Description:    Debian GNU/Linux 8.3 (jessie)
Release:        8.3
Codename:       jessie
$ nix-env --version
nix-env (Nix) 1.10
$ nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"16.09pre-git"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14807
