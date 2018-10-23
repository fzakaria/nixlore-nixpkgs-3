From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rng-tools: 5 -> 6.6, jitterentropy: init at 2.1.2
Date: Tue, 23 Oct 2018 21:52:59 +0000
Message-ID: <48843.c432434821@nixpkgs.nixlore.dev>
In-Reply-To: <48843@nixpkgs.nixlore.dev>
References: <48843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48843#issuecomment-432434821
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48843&attempt_id=06e572c6-e9d7-43df-841a-090b637c656d)

Attempted: jitterentropy

The following builds were skipped because they don't evaluate on x86_64-linux: rng-tools

Partial log (click to expand)
```
ln -s libjitterentropy.so.2 /nix/store/n71m1f6dbdcbn66qdr22bnm6xvas85nj-jitterentropy-2.1.2/lib/libjitterentropy.so
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/n71m1f6dbdcbn66qdr22bnm6xvas85nj-jitterentropy-2.1.2
shrinking /nix/store/n71m1f6dbdcbn66qdr22bnm6xvas85nj-jitterentropy-2.1.2/lib/libjitterentropy.so.2.1.2
gzipping man pages under /nix/store/n71m1f6dbdcbn66qdr22bnm6xvas85nj-jitterentropy-2.1.2/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n71m1f6dbdcbn66qdr22bnm6xvas85nj-jitterentropy-2.1.2/lib
patching script interpreter paths in /nix/store/n71m1f6dbdcbn66qdr22bnm6xvas85nj-jitterentropy-2.1.2
checking for references to /build in /nix/store/n71m1f6dbdcbn66qdr22bnm6xvas85nj-jitterentropy-2.1.2...
/nix/store/n71m1f6dbdcbn66qdr22bnm6xvas85nj-jitterentropy-2.1.2
```
