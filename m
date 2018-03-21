From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xercesc: 3.1.4 -> 3.2.1
Date: Wed, 21 Mar 2018 13:35:59 +0000
Message-ID: <37564.c374938305@nixpkgs.nixlore.dev>
In-Reply-To: <37564@nixpkgs.nixlore.dev>
References: <37564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37564#issuecomment-374938305
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37564&attempt_id=38316882-8005-4d8e-b784-b30efc958938)

Attempted: xercesc

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-exec-am'.
 /nix/store/s28xb9v7xf6axvf4a3av2mnczws2hsdg-coreutils-8.29/bin/mkdir -p '/nix/store/3c4n04ykdvlyi62yif5a6srxb3kqv40v-xerces-c-3.2.1/lib/pkgconfig'
 /nix/store/s28xb9v7xf6axvf4a3av2mnczws2hsdg-coreutils-8.29/bin/install -c -m 644 xerces-c.pc '/nix/store/3c4n04ykdvlyi62yif5a6srxb3kqv40v-xerces-c-3.2.1/lib/pkgconfig'
make[2]: Leaving directory '/private/tmp/nix-build-xerces-c-3.2.1.drv-0/xerces-c-3.2.1'
make[1]: Leaving directory '/private/tmp/nix-build-xerces-c-3.2.1.drv-0/xerces-c-3.2.1'
post-installation fixup
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/3c4n04ykdvlyi62yif5a6srxb3kqv40v-xerces-c-3.2.1/lib  /nix/store/3c4n04ykdvlyi62yif5a6srxb3kqv40v-xerces-c-3.2.1/bin
patching script interpreter paths in /nix/store/3c4n04ykdvlyi62yif5a6srxb3kqv40v-xerces-c-3.2.1
/nix/store/3c4n04ykdvlyi62yif5a6srxb3kqv40v-xerces-c-3.2.1
```
