From: "maxigit" <maxigit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't install ghc-7.8.4 on Mac Os : Yosemite
Date: Wed, 14 Jan 2015 15:23:15 +0000
Message-ID: <5768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5768
X-GitHub-Login: maxigit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-env -i ghc-7.8.4
...p DynaLoader.o ../../DynaLoader.o
rm -f libperl.dylib
env MACOSX_DEPLOYMENT_TARGET=10.3 cc -o libperl.dylib -fstack-protector -L/usr/lib -dynamiclib                             -compatibility_version                              5.20.0                       -current_version                 5.20.1                        -install_name /nix/store/23dii2liixakc3g275s2rh03ib0byz0d-perl-5.20.1/lib/perl5/5.20.1/darwin-2level/CORE/libperl.dylib op.o perl.o   gv.o toke.o perly.o pad.o regcomp.o dump.o util.o mg.o reentr.o mro.o keywords.o hv.o av.o run.o pp_hot.o sv.o pp.o scope.o pp_ctl.o pp_sys.o doop.o doio.o regexec.o utf8.o taint.o deb.o universal.o globals.o perlio.o perlapi.o numeric.o mathoms.o locale.o pp_pack.o pp_sort.o caretx.o   DynaLoader.o -ldl -lm -lc
ld: library not found for -ldylib1.o
clang: error: linker command failed with exit code 1 (use -v to see invocation)
make: **\* [libperl.dylib] Error 1
builder for ‘/nix/store/74qwh272n2b8s8fx1y8x87ja07nfh85x-perl-5.20.1.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/fii7nai7b09iwd16wx48463pcpjj4iyb-ghc-7.8.4.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/fii7nai7b09iwd16wx48463pcpjj4iyb-ghc-7.8.4.drv’ failed

What should I do ?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5768
