From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bootstrap-tools fails on darwin
Date: Thu, 15 Oct 2015 20:27:57 +0000
Message-ID: <10404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10404
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fails on both 10.10 and 10.11

```
building path(s) ‘/nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools’
Unpacking the bootstrap tools...
247227 blocks
Patching the tools...
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/[
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/ar
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/as
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/base64
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/basename
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/bash
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/bzip2
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/cat
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/chcon
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/chgrp
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/chmod
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/chown
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/chroot
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/cksum
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/clang-3.6
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/cmp
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/comm
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/cp
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/csplit
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/curl
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/cut
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/date
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/dd
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/df
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/diff
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/diff3
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/dircolors
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/dirname
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/dsymutil
error: install_name_tool: input file: /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/dsymutil is not a Mach-O file
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/du
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/echo
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/env
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/expand
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/expr
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/false
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/find
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/fmt
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/fold
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/gawk
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/grep
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/groups
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/gzip
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/head
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/hostid
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/id
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/install
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/install_name_tool
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/join
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/kill
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/ld
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/link
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/ln
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/logname
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/ls
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/make
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/md5sum
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/mkdir
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/mkfifo
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/mknod
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/mktemp
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/mv
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/nice
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/nl
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/nm
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/nohup
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/nproc
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/numfmt
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/od
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/otool
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/paste
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/patch
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/pr
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/printenv
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/printf
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/ptx
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/pwd
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/ranlib
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/readlink
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/realpath
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/rm
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/rmdir
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/sdiff
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/sed
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/seq
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/sleep
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/sort
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/split
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/stat
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/stdbuf
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/strip
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/stty
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/sum
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/sync
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/tac
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/tail
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/tar
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/tee
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/test
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/timeout
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/touch
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/tr
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/true
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/truncate
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/tsort
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/tty
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/uname
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/unexpand
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/uniq
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/unlink
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/uptime
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/wc
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/xargs
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/xz
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/yes
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/lib/libSystem.dylib
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/lib/libc++.1.0.dylib
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/lib/libc++abi.1.0.dylib
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/lib/libcrypto.1.0.0.dylib
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/lib/libcurl.4.dylib
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/lib/libgmp.10.dylib
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/lib/libgmpxx.4.dylib
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/lib/libiconv.2.dylib
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/lib/libicudata.55.1.dylib
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/lib/libicui18n.55.1.dylib
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/lib/libicuio.55.1.dylib
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/lib/libicule.55.1.dylib
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/lib/libiculx.55.1.dylib
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/lib/libicutest.55.1.dylib
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/lib/libicutu.55.1.dylib
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/lib/libicuuc.55.1.dylib
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/lib/libintl.8.dylib
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/lib/liblzma.5.dylib
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/lib/libpcre.1.dylib
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/lib/libpcrecpp.0.dylib
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/lib/libpcreposix.0.dylib
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/lib/libresolv.9.dylib
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/lib/libssh2.1.dylib
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/lib/libssl.1.0.0.dylib
patching /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/lib/libsystem_c.dylib
dyld: lazy symbol binding failed: Symbol not found: _exit
  Referenced from: /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/install_name_tool
  Expected in: /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/lib/libSystem.dylib

dyld: Symbol not found: _exit
  Referenced from: /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/bin/install_name_tool
  Expected in: /nix/store/1wwhr1v00vdlwlpa85mn7cry7p22fza4-bootstrap-tools/lib/libSystem.dylib

/nix/store/1lg26yp6k5waw1i9b17njfdwc1zzgqh8-unpack-bootstrap-tools.sh: line 20: 21507 Trace/BPT trap: 5       install_name_tool -id "$(dirname $i)/$(basename $id)" $i
builder for ‘/nix/store/7xw8jggpvvgm522r1yd0p4w0qxbxc58x-bootstrap-tools.drv’ failed with exit code 133
cannot build derivation ‘/nix/store/7khdhcja73610bk9n96pwd5ls10q2hz4-Libsystem-1197.1.1.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/kzpawal9fksdx35mm7f37yg7vphi0s90-autoconf-2.69.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/zh7j6z47ji58pw8bgjml2l8qx04h252q-automake-1.15.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/cz5i6il1mbw25lnnz939n6k5i39hd2pj-bash-4.3-p42.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/2igpgp1d1r0i7j14wkl9gm73k0ijhpvk-cmake-3.3.2.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/kzxaw6f877bhdgvz2ii0l9a37nmar5iq-dyld-239.4.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/vwmd0lhxdhgmkavbjh2w16s7j9x8s1vn-gettext-0.19.6.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/zsbp3knp42dzp2brq704yx899bx1gbkg-gnum4-1.4.17.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/ic9jwqsjc2vlkgwa13l1zc5sy63x3ph3-groff-1.22.3.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/671cdgyzl2csgn0wc6dbpl9zi7adlkm1-libc++-3.6.2.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/dv80a1nmhqbc75adv9j49y6xfcfckhbc-libc++abi-3.6.2.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/6pl5dyb9n3nx6glvy6y12ivrmw34bcp4-libiconv-41.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/dsc2d4j9iv1mpwxclarvniqgg7lynrh0-libtool-2.4.6.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/2f4550fngbkaafa4lbx8kyzkv4d1s9i7-perl-5.20.2.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/81qblbwgjv3xzvhh538wjmg3shfz91km-python-2.7.10.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/6k1vjc0ll6i8v6ycrg17v8lsq90dxw47-stdenv-darwin-boot-3.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/hsd4z68q7y4s4f9wdnd1jvdgfyyzwar5-stdenv-darwin-boot-4.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/b5ma49fng2xkl3r0hhb4j0pjphrjx23f-nix-env.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/b5ma49fng2xkl3r0hhb4j0pjphrjx23f-nix-env.drv’ failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10404
