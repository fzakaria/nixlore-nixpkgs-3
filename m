From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.xkbcomp: 1.4.0 -> 1.4.1
Date: Wed, 21 Mar 2018 15:48:46 +0000
Message-ID: <37577.c374987714@nixpkgs.nixlore.dev>
In-Reply-To: <37577@nixpkgs.nixlore.dev>
References: <37577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37577#issuecomment-374987714
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37577&attempt_id=8356f1c3-c10f-4808-8b08-53118c1b4a7b)

Attempted: xorg.xkbcomp

Partial log (click to expand)
```
 /nix/store/s28xb9v7xf6axvf4a3av2mnczws2hsdg-coreutils-8.29/bin/install -c -m 644 xkbcomp.pc '/nix/store/9wgamkv70dgz8w39m573dn9fimdkipfb-xkbcomp-1.4.1/lib/pkgconfig'
make[2]: Leaving directory '/private/tmp/nix-build-xkbcomp-1.4.1.drv-0/xkbcomp-1.4.1'
make[1]: Leaving directory '/private/tmp/nix-build-xkbcomp-1.4.1.drv-0/xkbcomp-1.4.1'
propagating requisites
post-installation fixup
gzipping man pages under /nix/store/9wgamkv70dgz8w39m573dn9fimdkipfb-xkbcomp-1.4.1/share/man/
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/9wgamkv70dgz8w39m573dn9fimdkipfb-xkbcomp-1.4.1/lib  /nix/store/9wgamkv70dgz8w39m573dn9fimdkipfb-xkbcomp-1.4.1/bin
patching script interpreter paths in /nix/store/9wgamkv70dgz8w39m573dn9fimdkipfb-xkbcomp-1.4.1
/nix/store/9wgamkv70dgz8w39m573dn9fimdkipfb-xkbcomp-1.4.1
```
