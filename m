From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.utop: 1.19.3 -> 2.1.0
Date: Thu, 28 Jun 2018 21:21:10 +0000
Message-ID: <42734.c401177146@nixpkgs.nixlore.dev>
In-Reply-To: <42734@nixpkgs.nixlore.dev>
References: <42734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42734#issuecomment-401177146
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42734&attempt_id=a23f742d-2986-4729-83da-ce524a5d0024)

Attempted: libbap

Partial log (click to expand)
```
install -m644 _build/bap/libbap.so /nix/store/zsja5g0qgq8qkr0flakqq6wy0d20mc75-libbap-master-2018-03-01/lib/
install -m644 _build/bap/generated/bap.h /nix/store/zsja5g0qgq8qkr0flakqq6wy0d20mc75-libbap-master-2018-03-01/include/
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zsja5g0qgq8qkr0flakqq6wy0d20mc75-libbap-master-2018-03-01
shrinking /nix/store/zsja5g0qgq8qkr0flakqq6wy0d20mc75-libbap-master-2018-03-01/lib/libbap.so
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zsja5g0qgq8qkr0flakqq6wy0d20mc75-libbap-master-2018-03-01/lib
patching script interpreter paths in /nix/store/zsja5g0qgq8qkr0flakqq6wy0d20mc75-libbap-master-2018-03-01
checking for references to /build in /nix/store/zsja5g0qgq8qkr0flakqq6wy0d20mc75-libbap-master-2018-03-01...
/nix/store/zsja5g0qgq8qkr0flakqq6wy0d20mc75-libbap-master-2018-03-01
```
