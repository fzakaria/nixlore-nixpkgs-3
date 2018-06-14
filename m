From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libndp: 1.6 -> 1.7
Date: Thu, 14 Jun 2018 13:22:12 +0000
Message-ID: <42003.c397294053@nixpkgs.nixlore.dev>
In-Reply-To: <42003@nixpkgs.nixlore.dev>
References: <42003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42003#issuecomment-397294053
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42003&attempt_id=558b3f77-021a-4418-a72f-a79b34cebba0)

Attempted: libndp

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6qbpp3l5qp4lyzykjf4knl1ba33653c2-libndp-1.7
shrinking /nix/store/6qbpp3l5qp4lyzykjf4knl1ba33653c2-libndp-1.7/bin/ndptool
shrinking /nix/store/6qbpp3l5qp4lyzykjf4knl1ba33653c2-libndp-1.7/lib/libndp.so.0.1.1
gzipping man pages under /nix/store/6qbpp3l5qp4lyzykjf4knl1ba33653c2-libndp-1.7/share/man/
strip is /nix/store/9izld2rdcq40lvlf6vjvyf2ps9vsn6bp-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6qbpp3l5qp4lyzykjf4knl1ba33653c2-libndp-1.7/lib  /nix/store/6qbpp3l5qp4lyzykjf4knl1ba33653c2-libndp-1.7/bin
patching script interpreter paths in /nix/store/6qbpp3l5qp4lyzykjf4knl1ba33653c2-libndp-1.7
checking for references to /build in /nix/store/6qbpp3l5qp4lyzykjf4knl1ba33653c2-libndp-1.7...
/nix/store/6qbpp3l5qp4lyzykjf4knl1ba33653c2-libndp-1.7
```
