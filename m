From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libupnp: 1.6.21 -> 1.8.3
Date: Sat, 17 Mar 2018 04:40:16 +0000
Message-ID: <37213.c373893968@nixpkgs.nixlore.dev>
In-Reply-To: <37213@nixpkgs.nixlore.dev>
References: <37213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37213#issuecomment-373893968
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37213&attempt_id=d51639e1-88d1-4fa4-84af-1bdd95a1befa)

Attempted: libupnp

Partial log (click to expand)
```
make[2]: Entering directory '/private/tmp/nix-build-libupnp-1.8.3.drv-0/source'
 /nix/store/s28xb9v7xf6axvf4a3av2mnczws2hsdg-coreutils-8.29/bin/mkdir -p '/nix/store/lwbg2pcjqgdzbgb99gvzwq6nikl3v4v5-libupnp-1.8.3/lib/pkgconfig'
 /nix/store/s28xb9v7xf6axvf4a3av2mnczws2hsdg-coreutils-8.29/bin/install -c -m 644 libupnp.pc '/nix/store/lwbg2pcjqgdzbgb99gvzwq6nikl3v4v5-libupnp-1.8.3/lib/pkgconfig'
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-libupnp-1.8.3.drv-0/source'
make[1]: Leaving directory '/private/tmp/nix-build-libupnp-1.8.3.drv-0/source'
post-installation fixup
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/lwbg2pcjqgdzbgb99gvzwq6nikl3v4v5-libupnp-1.8.3/lib
patching script interpreter paths in /nix/store/lwbg2pcjqgdzbgb99gvzwq6nikl3v4v5-libupnp-1.8.3
```
