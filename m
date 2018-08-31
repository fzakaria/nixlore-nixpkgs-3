From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] augeas: 1.10.1 -> 1.11.0
Date: Fri, 31 Aug 2018 06:26:07 +0000
Message-ID: <45848.c417565013@nixpkgs.nixlore.dev>
In-Reply-To: <45848@nixpkgs.nixlore.dev>
References: <45848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45848#issuecomment-417565013
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45848&attempt_id=0b8851bf-5f0c-4a03-a557-4f3eb635d3d7)

Attempted: augeas

Partial log (click to expand)
```
shrinking /nix/store/nmpjk5xnv81ni32v53lmgy4g3vs6997a-augeas-1.11.0/bin/augparse
shrinking /nix/store/nmpjk5xnv81ni32v53lmgy4g3vs6997a-augeas-1.11.0/bin/augtool
shrinking /nix/store/nmpjk5xnv81ni32v53lmgy4g3vs6997a-augeas-1.11.0/lib/libaugeas.so.0.24.1
shrinking /nix/store/nmpjk5xnv81ni32v53lmgy4g3vs6997a-augeas-1.11.0/lib/libfa.so.1.5.2
gzipping man pages under /nix/store/nmpjk5xnv81ni32v53lmgy4g3vs6997a-augeas-1.11.0/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nmpjk5xnv81ni32v53lmgy4g3vs6997a-augeas-1.11.0/lib  /nix/store/nmpjk5xnv81ni32v53lmgy4g3vs6997a-augeas-1.11.0/bin
patching script interpreter paths in /nix/store/nmpjk5xnv81ni32v53lmgy4g3vs6997a-augeas-1.11.0
checking for references to /build in /nix/store/nmpjk5xnv81ni32v53lmgy4g3vs6997a-augeas-1.11.0...
/nix/store/nmpjk5xnv81ni32v53lmgy4g3vs6997a-augeas-1.11.0
```
