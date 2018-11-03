From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-asm: fix build on macOS Mojave
Date: Sat, 03 Nov 2018 08:23:30 +0000
Message-ID: <49673.c435570023@nixpkgs.nixlore.dev>
In-Reply-To: <49673@nixpkgs.nixlore.dev>
References: <49673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49673#issuecomment-435570023
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49673&attempt_id=d4a7ce56-6354-4f65-a134-856d59bbda5f)

Attempted: cargo-asm

Partial log (click to expand)
```
   Compiling serde_derive v1.0.66
   Compiling structopt v0.2.10
   Compiling cargo-asm v0.1.16 (/private/tmp/nix-build-cargo-asm-0.1.16.drv-0/source)
    Finished release [optimized] target(s) in 48.97s
installing
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/m0qqg52rlc1yp216p77gdsx8ppp65wd1-cargo-asm-0.1.16/bin
patching script interpreter paths in /nix/store/m0qqg52rlc1yp216p77gdsx8ppp65wd1-cargo-asm-0.1.16
/nix/store/m0qqg52rlc1yp216p77gdsx8ppp65wd1-cargo-asm-0.1.16
```
