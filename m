From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost167: Add lockfree next_prior patch
Date: Sat, 14 Jul 2018 21:55:38 +0000
Message-ID: <43313.c405052363@nixpkgs.nixlore.dev>
In-Reply-To: <43313@nixpkgs.nixlore.dev>
References: <43313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43313#issuecomment-405052363
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43313&attempt_id=c44bbc59-d0ea-4571-b6c7-7ba53304c2ee)

Attempted: boost167

Partial log (click to expand)
```
shrinking /nix/store/bx5l2kx3ks4zmxgrgdrq5saddnkiysr0-boost-1.67_0/lib/libboost_atomic.so.1.67.0
strip is /nix/store/h0nc84ybvb8g724fwysvcghh1675wjli-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bx5l2kx3ks4zmxgrgdrq5saddnkiysr0-boost-1.67_0/lib
patching script interpreter paths in /nix/store/bx5l2kx3ks4zmxgrgdrq5saddnkiysr0-boost-1.67_0
checking for references to /build in /nix/store/bx5l2kx3ks4zmxgrgdrq5saddnkiysr0-boost-1.67_0...
shrinking RPATHs of ELF executables and libraries in /nix/store/8h8ynaw2ydfmgighf61idbjcfw91axgh-boost-1.67_0-dev
strip is /nix/store/h0nc84ybvb8g724fwysvcghh1675wjli-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/8h8ynaw2ydfmgighf61idbjcfw91axgh-boost-1.67_0-dev
checking for references to /build in /nix/store/8h8ynaw2ydfmgighf61idbjcfw91axgh-boost-1.67_0-dev...
/nix/store/bx5l2kx3ks4zmxgrgdrq5saddnkiysr0-boost-1.67_0
```
