From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knot-dns: 2.6.5 -> 2.6.6
Date: Thu, 12 Apr 2018 14:06:40 +0000
Message-ID: <38846.c380817416@nixpkgs.nixlore.dev>
In-Reply-To: <38846@nixpkgs.nixlore.dev>
References: <38846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38846#issuecomment-380817416
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38846&attempt_id=6a4c088e-8fd5-46b2-aa86-85b18470b9da)

Attempted: knot-dns

Partial log (click to expand)
```
shrinking /nix/store/6kym6pzr9lhk362mr9b8c8mvhqhchxhx-knot-dns-2.6.6/lib/libknot.so.7.0.0
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6kym6pzr9lhk362mr9b8c8mvhqhchxhx-knot-dns-2.6.6/lib
patching script interpreter paths in /nix/store/6kym6pzr9lhk362mr9b8c8mvhqhchxhx-knot-dns-2.6.6
checking for references to /tmp/nix-build-knot-dns-2.6.6.drv-0 in /nix/store/6kym6pzr9lhk362mr9b8c8mvhqhchxhx-knot-dns-2.6.6...
shrinking RPATHs of ELF executables and libraries in /nix/store/6qzp36p1d0bfxlgz7fi64llgwp89mkhw-knot-dns-2.6.6-dev
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6qzp36p1d0bfxlgz7fi64llgwp89mkhw-knot-dns-2.6.6-dev/lib
patching script interpreter paths in /nix/store/6qzp36p1d0bfxlgz7fi64llgwp89mkhw-knot-dns-2.6.6-dev
checking for references to /tmp/nix-build-knot-dns-2.6.6.drv-0 in /nix/store/6qzp36p1d0bfxlgz7fi64llgwp89mkhw-knot-dns-2.6.6-dev...
```
