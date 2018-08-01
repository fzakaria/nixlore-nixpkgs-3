From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-asm: init at 0.1.16
Date: Wed, 01 Aug 2018 12:58:52 +0000
Message-ID: <44182.c409565767@nixpkgs.nixlore.dev>
In-Reply-To: <44182@nixpkgs.nixlore.dev>
References: <44182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44182#issuecomment-409565767
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44182&attempt_id=6ffb9eac-6f3f-4cf4-a9e3-451d8868217e)

Attempted: cargo-asm

Partial log (click to expand)
```
   Compiling serde_derive v1.0.66
   Compiling structopt v0.2.10
   Compiling cargo-asm v0.1.16 (file:///private/tmp/nix-build-cargo-asm-0.1.16.drv-0/source)
    Finished release [optimized] target(s) in 3m 8.87s
installing
post-installation fixup
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/z8zkr1xq8px4piyw7fcam5kkjp3npdnz-cargo-asm-0.1.16/bin
patching script interpreter paths in /nix/store/z8zkr1xq8px4piyw7fcam5kkjp3npdnz-cargo-asm-0.1.16
/nix/store/z8zkr1xq8px4piyw7fcam5kkjp3npdnz-cargo-asm-0.1.16
```
