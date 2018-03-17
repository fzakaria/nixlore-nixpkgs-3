From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbitcoin-explorer: 3.4.0 -> 3.5.0
Date: Sat, 17 Mar 2018 03:57:45 +0000
Message-ID: <37210.c373892214@nixpkgs.nixlore.dev>
In-Reply-To: <37210@nixpkgs.nixlore.dev>
References: <37210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37210#issuecomment-373892214
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37210&attempt_id=5e89327a-e82f-439a-94e8-7dbdd7d951eb)

Attempted: libbitcoin-explorer

Partial log (click to expand)
```
 /nix/store/s28xb9v7xf6axvf4a3av2mnczws2hsdg-coreutils-8.29/bin/mkdir -p '/nix/store/mp5b83zq0vqwil9mx3fqc4igh8kmb4sc-libbitcoin-explorer-3.5.0/lib/pkgconfig'
 /nix/store/s28xb9v7xf6axvf4a3av2mnczws2hsdg-coreutils-8.29/bin/install -c -m 644 libbitcoin-explorer.pc '/nix/store/mp5b83zq0vqwil9mx3fqc4igh8kmb4sc-libbitcoin-explorer-3.5.0/lib/pkgconfig'
 /nix/store/s28xb9v7xf6axvf4a3av2mnczws2hsdg-coreutils-8.29/bin/mkdir -p '/nix/store/mp5b83zq0vqwil9mx3fqc4igh8kmb4sc-libbitcoin-explorer-3.5.0/etc/libbitcoin'
 /nix/store/s28xb9v7xf6axvf4a3av2mnczws2hsdg-coreutils-8.29/bin/install -c -m 644 data/bx.cfg '/nix/store/mp5b83zq0vqwil9mx3fqc4igh8kmb4sc-libbitcoin-explorer-3.5.0/etc/libbitcoin'
make[1]: Leaving directory '/private/tmp/nix-build-libbitcoin-explorer-3.5.0.drv-0/source'
post-installation fixup
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/mp5b83zq0vqwil9mx3fqc4igh8kmb4sc-libbitcoin-explorer-3.5.0/lib  /nix/store/mp5b83zq0vqwil9mx3fqc4igh8kmb4sc-libbitcoin-explorer-3.5.0/bin
patching script interpreter paths in /nix/store/mp5b83zq0vqwil9mx3fqc4igh8kmb4sc-libbitcoin-explorer-3.5.0
/nix/store/mp5b83zq0vqwil9mx3fqc4igh8kmb4sc-libbitcoin-explorer-3.5.0
```
