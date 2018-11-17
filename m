From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clightning: 0.6.1 -> 0.6.2
Date: Sat, 17 Nov 2018 23:11:44 +0000
Message-ID: <50530.c439654477@nixpkgs.nixlore.dev>
In-Reply-To: <50530@nixpkgs.nixlore.dev>
References: <50530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50530#issuecomment-439654477
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50530&attempt_id=0b653b8c-79fe-4181-a10b-763e89d61b10)

Attempted: clightning

Partial log (click to expand)
```
shrinking /nix/store/kian3lhw5fwzj4b3yfn6fabxp8lz6bm7-clightning-0.6.2/libexec/c-lightning/lightning_closingd
shrinking /nix/store/kian3lhw5fwzj4b3yfn6fabxp8lz6bm7-clightning-0.6.2/libexec/c-lightning/lightning_channeld
shrinking /nix/store/kian3lhw5fwzj4b3yfn6fabxp8lz6bm7-clightning-0.6.2/bin/lightningd
shrinking /nix/store/kian3lhw5fwzj4b3yfn6fabxp8lz6bm7-clightning-0.6.2/bin/lightning-cli
gzipping man pages under /nix/store/kian3lhw5fwzj4b3yfn6fabxp8lz6bm7-clightning-0.6.2/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kian3lhw5fwzj4b3yfn6fabxp8lz6bm7-clightning-0.6.2/libexec  /nix/store/kian3lhw5fwzj4b3yfn6fabxp8lz6bm7-clightning-0.6.2/bin
patching script interpreter paths in /nix/store/kian3lhw5fwzj4b3yfn6fabxp8lz6bm7-clightning-0.6.2
checking for references to /build in /nix/store/kian3lhw5fwzj4b3yfn6fabxp8lz6bm7-clightning-0.6.2...
/nix/store/kian3lhw5fwzj4b3yfn6fabxp8lz6bm7-clightning-0.6.2
```
