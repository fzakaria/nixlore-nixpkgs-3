From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llvm-packages: fix manpages on darwin
Date: Fri, 27 Jul 2018 20:40:13 +0000
Message-ID: <44164.c408532932@nixpkgs.nixlore.dev>
In-Reply-To: <44164@nixpkgs.nixlore.dev>
References: <44164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44164#issuecomment-408532932
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44164&attempt_id=9f27a782-f409-441c-9fec-bc71a6f6f2d5)

Attempted: llvm-manpages

Partial log (click to expand)
```
-- Installing: /nix/store/ygq2mkpcjzqfmnc9fs96dg9ajla92yzz-llvm-manpages-5.0.2/share/man/man1/llvm-build.1
-- Installing: /nix/store/ygq2mkpcjzqfmnc9fs96dg9ajla92yzz-llvm-manpages-5.0.2/share/man/man1/lit.1
make: Leaving directory '/build/llvm/build/docs'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ygq2mkpcjzqfmnc9fs96dg9ajla92yzz-llvm-manpages-5.0.2
gzipping man pages under /nix/store/ygq2mkpcjzqfmnc9fs96dg9ajla92yzz-llvm-manpages-5.0.2/share/man/
strip is /nix/store/a245zacjzf3qw0davhvlfarihcy2yyrc-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/ygq2mkpcjzqfmnc9fs96dg9ajla92yzz-llvm-manpages-5.0.2
checking for references to /build in /nix/store/ygq2mkpcjzqfmnc9fs96dg9ajla92yzz-llvm-manpages-5.0.2...
/nix/store/ygq2mkpcjzqfmnc9fs96dg9ajla92yzz-llvm-manpages-5.0.2
```
