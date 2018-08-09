From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccrypt: 1.10 -> 1.11
Date: Thu, 09 Aug 2018 02:20:17 +0000
Message-ID: <44794.c411615634@nixpkgs.nixlore.dev>
In-Reply-To: <44794@nixpkgs.nixlore.dev>
References: <44794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44794#issuecomment-411615634
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44794&attempt_id=58303c7c-1fb6-4fcc-be1a-a286b91de8dd)

Attempted: ccrypt

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1zj2x6qlhbzb4ka90j20zvw6hza8yny9-ccrypt-1.11
shrinking /nix/store/1zj2x6qlhbzb4ka90j20zvw6hza8yny9-ccrypt-1.11/bin/ccguess
shrinking /nix/store/1zj2x6qlhbzb4ka90j20zvw6hza8yny9-ccrypt-1.11/bin/ccrypt
gzipping man pages under /nix/store/1zj2x6qlhbzb4ka90j20zvw6hza8yny9-ccrypt-1.11/share/man/
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1zj2x6qlhbzb4ka90j20zvw6hza8yny9-ccrypt-1.11/bin
patching script interpreter paths in /nix/store/1zj2x6qlhbzb4ka90j20zvw6hza8yny9-ccrypt-1.11
checking for references to /build in /nix/store/1zj2x6qlhbzb4ka90j20zvw6hza8yny9-ccrypt-1.11...
/nix/store/1zj2x6qlhbzb4ka90j20zvw6hza8yny9-ccrypt-1.11
```
