From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: enable colors
Date: Tue, 03 Jul 2018 23:27:16 +0000
Message-ID: <42932.c402319685@nixpkgs.nixlore.dev>
In-Reply-To: <42932@nixpkgs.nixlore.dev>
References: <42932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42932#issuecomment-402319685
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42932&attempt_id=805ff8fb-082b-4b2a-bd62-673a0d213f3c)

Attempted: stdenv

Partial log (click to expand)
```
shrinking /nix/store/lqaq5639i7zza7rswlgp5k0kw8k03bns-findutils-4.6.0/bin/find
gzipping man pages under /nix/store/lqaq5639i7zza7rswlgp5k0kw8k03bns-findutils-4.6.0/share/man/
strip is /nix/store/gfgczbs0cy0blibb0acv39cayq7qbplg-bootstrap-tools/bin/strip
stripping (with command strip and flags -S) in /nix/store/lqaq5639i7zza7rswlgp5k0kw8k03bns-findutils-4.6.0/libexec  /nix/store/lqaq5639i7zza7rswlgp5k0kw8k03bns-findutils-4.6.0/bin
checking for references to /build in /nix/store/lqaq5639i7zza7rswlgp5k0kw8k03bns-findutils-4.6.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/74m418038zpyh089rmk25p2rklp58hmp-findutils-4.6.0-info
strip is /nix/store/gfgczbs0cy0blibb0acv39cayq7qbplg-bootstrap-tools/bin/strip
checking for references to /build in /nix/store/74m418038zpyh089rmk25p2rklp58hmp-findutils-4.6.0-info...
building '/nix/store/yrn2ngglkaiy3dl5kc93gjvlbk1m5xix-stdenv-linux.drv'...
/nix/store/kfnsgi66dx0d6sab0xf3nv3r9zdd24jd-stdenv-linux
```
