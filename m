From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cctools: configure.ac:62: error: required file './ltmain.sh' not found
Date: Mon, 20 Jul 2015 13:49:12 +0000
Message-ID: <8905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8905
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

when building stdenvDarwinPure on  OSX 10.10.4
nixpkgs master / 745690717e24179d48e556ae487af77260eee49a

```
building path(s) ‘/nix/store/4wdnjq5nybls6r6sqfxpz9lma2bhgim8-cctools-port-862’
unpacking sources
unpacking source archive /nix/store/vw1v499448is2dkxqa287rlxvz536qd5-59d21d2c793c51d205c8b4ab14b9b28e63c72445.tar.gz
source root is cctools-port-59d21d2c793c51d205c8b4ab14b9b28e63c72445
patching sources
applying patch /nix/store/z8xm7gv55rnbig8vacadf10ifvh3dz6z-ld-rpath-nonfinal.patch
patching file cctools/ld64/src/ld/Options.cpp
Hunk #1 succeeded at 4690 (offset 515 lines).
applying patch /nix/store/r9iy2wdkq3w0n1hbyg92c2sqg3vcbkhl-ld-ignore-rpath-link.patch
patching file cctools/ld64/src/ld/Options.cpp
Hunk #1 succeeded at 2713 (offset 191 lines).
patching script interpreter paths in tools
tools/create_cctools_merge_patch.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/z2c50vxq7r3rwbrsagvs1jw9ylxh20s9-bash-4.3-p39/bin/bash "
tools/create_ld64_merge_patch.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/z2c50vxq7r3rwbrsagvs1jw9ylxh20s9-bash-4.3-p39/bin/bash "
tools/fix_unistd_issue.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/z2c50vxq7r3rwbrsagvs1jw9ylxh20s9-bash-4.3-p39/bin/bash "
configuring
/nix/store/v91nkm9lqqkx13f7bwrggsavazkajw2b-libtool-2.4.6/bin/libtoolize: line 2380: syntax error near unexpected token `('
/nix/store/v91nkm9lqqkx13f7bwrggsavazkajw2b-libtool-2.4.6/bin/libtoolize: line 2380: `       automake:       `($AUTOMAKE --version) 2>/dev/null |$SED 1q`'
configure.ac:62: installing './compile'
configure.ac:3: installing './config.guess'
configure.ac:3: installing './config.sub'
configure.ac:52: installing './install-sh'
configure.ac:62: error: required file './ltmain.sh' not found
configure.ac:52: installing './missing'
Makefile.am: installing './INSTALL'
builder for ‘/nix/store/dpqpqdd731i7fi8x3wjwj6yg44s8hslq-cctools-port-862.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/x64ar9rabvp1fqnf0zrgrxwjfhrwci6d-stdenv-darwin.drv’: 1 dependencies couldn't be built
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8905
