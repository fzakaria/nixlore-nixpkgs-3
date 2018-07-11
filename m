From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tio: 1.30 -> 1.31
Date: Wed, 11 Jul 2018 05:12:34 +0000
Message-ID: <43322.c404047114@nixpkgs.nixlore.dev>
In-Reply-To: <43322@nixpkgs.nixlore.dev>
References: <43322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43322#issuecomment-404047114
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43322&attempt_id=836b89e7-9be9-48e6-8298-5a17fb0de35a)

Attempted: tio

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hf1vpldpc9jznsj2ki877ygpqh2hfakf-tio-1.31
shrinking /nix/store/hf1vpldpc9jznsj2ki877ygpqh2hfakf-tio-1.31/bin/tio
gzipping man pages under /nix/store/hf1vpldpc9jznsj2ki877ygpqh2hfakf-tio-1.31/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hf1vpldpc9jznsj2ki877ygpqh2hfakf-tio-1.31/bin
patching script interpreter paths in /nix/store/hf1vpldpc9jznsj2ki877ygpqh2hfakf-tio-1.31
checking for references to /build in /nix/store/hf1vpldpc9jznsj2ki877ygpqh2hfakf-tio-1.31...
/nix/store/hf1vpldpc9jznsj2ki877ygpqh2hfakf-tio-1.31
```
