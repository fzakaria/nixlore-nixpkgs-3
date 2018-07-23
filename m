From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tig: 2.3.3 -> 2.4.0
Date: Mon, 23 Jul 2018 12:29:24 +0000
Message-ID: <44008.c407041140@nixpkgs.nixlore.dev>
In-Reply-To: <44008@nixpkgs.nixlore.dev>
References: <44008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44008#issuecomment-407041140
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44008&attempt_id=a9385655-4f14-45ee-9fa9-9c3e78f1fe35)

Attempted: tig

Partial log (click to expand)
```
rm doc/tigmanual.7.xml doc/tig.1.xml doc/tigrc.5.xml
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/a6wz6wc230wyf8l2ksvqcfc39f8wy1i7-tig-2.4.0
shrinking /nix/store/a6wz6wc230wyf8l2ksvqcfc39f8wy1i7-tig-2.4.0/bin/.tig-wrapped
gzipping man pages under /nix/store/a6wz6wc230wyf8l2ksvqcfc39f8wy1i7-tig-2.4.0/share/man/
strip is /nix/store/fzsyclvxz1p2ia83caniy93v8cwarg0j-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a6wz6wc230wyf8l2ksvqcfc39f8wy1i7-tig-2.4.0/bin
patching script interpreter paths in /nix/store/a6wz6wc230wyf8l2ksvqcfc39f8wy1i7-tig-2.4.0
checking for references to /build in /nix/store/a6wz6wc230wyf8l2ksvqcfc39f8wy1i7-tig-2.4.0...
/nix/store/a6wz6wc230wyf8l2ksvqcfc39f8wy1i7-tig-2.4.0
```
