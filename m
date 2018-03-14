From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixman: fix on Darwin (in staging)
Date: Wed, 14 Mar 2018 18:28:34 +0000
Message-ID: <36990.c373127953@nixpkgs.nixlore.dev>
In-Reply-To: <36990@nixpkgs.nixlore.dev>
References: <36990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36990#issuecomment-373127953
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36990&attempt_id=47f2264c-bc17-4da0-8c1f-1741d737c343)

Attempted: pixman

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-exec-am'.
 /nix/store/s28xb9v7xf6axvf4a3av2mnczws2hsdg-coreutils-8.29/bin/mkdir -p '/nix/store/rqvxam0kpwvvmvpk4gzvs5ix71qrx3r4-pixman-0.34.0/lib/pkgconfig'
 /nix/store/s28xb9v7xf6axvf4a3av2mnczws2hsdg-coreutils-8.29/bin/install -c -m 644 pixman-1.pc '/nix/store/rqvxam0kpwvvmvpk4gzvs5ix71qrx3r4-pixman-0.34.0/lib/pkgconfig'
make[2]: Leaving directory '/private/tmp/nix-build-pixman-0.34.0.drv-0/pixman-0.34.0'
make[1]: Leaving directory '/private/tmp/nix-build-pixman-0.34.0.drv-0/pixman-0.34.0'
post-installation fixup
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/rqvxam0kpwvvmvpk4gzvs5ix71qrx3r4-pixman-0.34.0/lib
patching script interpreter paths in /nix/store/rqvxam0kpwvvmvpk4gzvs5ix71qrx3r4-pixman-0.34.0
/nix/store/rqvxam0kpwvvmvpk4gzvs5ix71qrx3r4-pixman-0.34.0
```
