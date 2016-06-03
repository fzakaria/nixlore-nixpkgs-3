From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadowsocks-libev: 2.4.6 -> 2.4.7
Date: Fri, 03 Jun 2016 13:51:49 +0000
Message-ID: <15951.c223584153@nixpkgs.nixlore.dev>
In-Reply-To: <15951@nixpkgs.nixlore.dev>
References: <15951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15951#issuecomment-223584153
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Travis error seems to be legit:

```
building path(s) ‘/nix/store/pcqi8mgpqskbv5mhp8m8cz6c5p3rrira-shadowsocks-libev-2.4.7’
unpacking sources
unpacking source archive /nix/store/mgmvv3sjw78n1bny7v2x5ggykhqcbxfg-v2.4.7.tar.gz
source root is shadowsocks-libev-2.4.7
setting SOURCE_DATE_EPOCH to timestamp 1464779271 of file shadowsocks-libev-2.4.7/src/win32.h
patching sources
configuring
fixing libtool script ./libsodium/build-aux/ltmain.sh
fixing libtool script ./auto/ltmain.sh
no configure script, doing nothing
building
no Makefile, doing nothing
installing
install flags: install    
make: *** No rule to make target 'install'.  Stop.
builder for ‘/nix/store/riq3a6rcgfphz2p8fbg3r1g7lm0yr54d-shadowsocks-libev-2.4.7.drv’ failed with exit code 2
error: build of ‘/nix/store/riq3a6rcgfphz2p8fbg3r1g7lm0yr54d-shadowsocks-libev-2.4.7.drv’ failed
The invocation of "nix-build -A shadowsocks-libev /home/travis/.nox/nixpkgs" failed
```
