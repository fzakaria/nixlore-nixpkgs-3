From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Carnix: 0.6.1 -> 0.6.4
Date: Sun, 28 Jan 2018 19:42:42 +0000
Message-ID: <34363.r92063352@nixpkgs.nixlore.dev>
In-Reply-To: <34363@nixpkgs.nixlore.dev>
References: <34363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34363#pullrequestreview-92063352
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux

Partial log (click to expand)
```
no configure script, doing nothing
building
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/yy0nax0hjndznl8cl0h8lv2h67k94svf-rust_carnix-0.6.4
strip is /nix/store/mdyy001q67hiks0g24ra53z7ckm4jfr4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/yy0nax0hjndznl8cl0h8lv2h67k94svf-rust_carnix-0.6.4/lib 
patching script interpreter paths in /nix/store/yy0nax0hjndznl8cl0h8lv2h67k94svf-rust_carnix-0.6.4
checking for references to /tmp/nix-build-rust_carnix-0.6.4.drv-0 in /nix/store/yy0nax0hjndznl8cl0h8lv2h67k94svf-rust_carnix-0.6.4...
/nix/store/yy0nax0hjndznl8cl0h8lv2h67k94svf-rust_carnix-0.6.4
```
[Full log](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34363)
