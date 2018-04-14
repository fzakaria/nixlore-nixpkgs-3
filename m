From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {cc,bintools}-wrapper: fix removal of unsupported hardening flags
Date: Sat, 14 Apr 2018 19:21:29 +0000
Message-ID: <38941.c381353705@nixpkgs.nixlore.dev>
In-Reply-To: <38941@nixpkgs.nixlore.dev>
References: <38941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38941#issuecomment-381353705
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38941&attempt_id=05d7bc2c-e9e0-43f3-ae0e-ae2ff7044ed0)

Attempted: stdenv

Partial log (click to expand)
```
shrinking /nix/store/8vgw7mm8swl1h51a4clvalmcqcsr43kq-findutils-4.6.0/bin/find
gzipping man pages under /nix/store/8vgw7mm8swl1h51a4clvalmcqcsr43kq-findutils-4.6.0/share/man/
strip is /nix/store/gfgczbs0cy0blibb0acv39cayq7qbplg-bootstrap-tools/bin/strip
stripping (with command strip and flags -S) in /nix/store/8vgw7mm8swl1h51a4clvalmcqcsr43kq-findutils-4.6.0/libexec  /nix/store/8vgw7mm8swl1h51a4clvalmcqcsr43kq-findutils-4.6.0/bin
checking for references to /build in /nix/store/8vgw7mm8swl1h51a4clvalmcqcsr43kq-findutils-4.6.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/wxh45y7dhh0cl5sv16ql2v6r0bhp6l47-findutils-4.6.0-info
strip is /nix/store/gfgczbs0cy0blibb0acv39cayq7qbplg-bootstrap-tools/bin/strip
checking for references to /build in /nix/store/wxh45y7dhh0cl5sv16ql2v6r0bhp6l47-findutils-4.6.0-info...
building '/nix/store/mb332b6bqv9vjix83sy2pg1fzch4zkwd-stdenv-linux.drv'...
/nix/store/c7mmflzhbxkhi97ny6b2p38sb5rbldgk-stdenv-linux
```
