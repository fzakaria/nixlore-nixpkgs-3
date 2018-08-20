From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wabt: init at 1.0.5
Date: Mon, 20 Aug 2018 03:09:30 +0000
Message-ID: <45361.c414185536@nixpkgs.nixlore.dev>
In-Reply-To: <45361@nixpkgs.nixlore.dev>
References: <45361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45361#issuecomment-414185536
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45361&attempt_id=40bee969-7c37-42df-8a3c-8d73b1f8154d)

Attempted: wabt

Partial log (click to expand)
```
shrinking /nix/store/4wmpa4zpiswk9yg9p3gyx1kzphfl9lx7-wabt-1.0.5/bin/wasm-opcodecnt
shrinking /nix/store/4wmpa4zpiswk9yg9p3gyx1kzphfl9lx7-wabt-1.0.5/bin/wasm2c
shrinking /nix/store/4wmpa4zpiswk9yg9p3gyx1kzphfl9lx7-wabt-1.0.5/bin/wasm2wat
shrinking /nix/store/4wmpa4zpiswk9yg9p3gyx1kzphfl9lx7-wabt-1.0.5/bin/wast2json
shrinking /nix/store/4wmpa4zpiswk9yg9p3gyx1kzphfl9lx7-wabt-1.0.5/bin/wat2wasm
strip is /nix/store/4md2i310zklkkl5j41yw70gcwgn4kav5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4wmpa4zpiswk9yg9p3gyx1kzphfl9lx7-wabt-1.0.5/bin
patching script interpreter paths in /nix/store/4wmpa4zpiswk9yg9p3gyx1kzphfl9lx7-wabt-1.0.5
checking for references to /build in /nix/store/4wmpa4zpiswk9yg9p3gyx1kzphfl9lx7-wabt-1.0.5...
/nix/store/4wmpa4zpiswk9yg9p3gyx1kzphfl9lx7-wabt-1.0.5
```
