From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etherape: 0.9.17 -> 0.9.18
Date: Sat, 16 Jun 2018 12:14:33 +0000
Message-ID: <42068.c397808346@nixpkgs.nixlore.dev>
In-Reply-To: <42068@nixpkgs.nixlore.dev>
References: <42068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42068#issuecomment-397808346
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42068&attempt_id=3976a2ad-53a7-4a85-a892-6502bccd2c35)

Attempted: etherape

Partial log (click to expand)
```
make[1]: Leaving directory '/build/etherape-0.9.18'
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fwd0va0yq72lnjhhs7yw6g1scii4bjbc-etherape-0.9.18
shrinking /nix/store/fwd0va0yq72lnjhhs7yw6g1scii4bjbc-etherape-0.9.18/bin/etherape
gzipping man pages under /nix/store/fwd0va0yq72lnjhhs7yw6g1scii4bjbc-etherape-0.9.18/share/man/
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fwd0va0yq72lnjhhs7yw6g1scii4bjbc-etherape-0.9.18/bin
patching script interpreter paths in /nix/store/fwd0va0yq72lnjhhs7yw6g1scii4bjbc-etherape-0.9.18
checking for references to /build in /nix/store/fwd0va0yq72lnjhhs7yw6g1scii4bjbc-etherape-0.9.18...
```
