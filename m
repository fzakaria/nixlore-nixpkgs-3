From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] testssl: 2.9.5-6 -> 2.9.5-7
Date: Mon, 24 Sep 2018 15:30:59 +0000
Message-ID: <47274.c424017712@nixpkgs.nixlore.dev>
In-Reply-To: <47274@nixpkgs.nixlore.dev>
References: <47274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47274#issuecomment-424017712
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47274&attempt_id=22c1a95c-a7fa-4c29-8ef4-c769ecc7120b)

Attempted: testssl

Partial log (click to expand)
```
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
strip is /nix/store/4w56qihlrddav67p7d1vy5qkyayaqw11-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/p0h32d0wcvfj5s0fw19j47qs6cl86ahh-testssl.sh-2.9.5-7/bin
patching script interpreter paths in /nix/store/p0h32d0wcvfj5s0fw19j47qs6cl86ahh-testssl.sh-2.9.5-7
/nix/store/p0h32d0wcvfj5s0fw19j47qs6cl86ahh-testssl.sh-2.9.5-7/bin/.testssl.sh-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/z2pc6bbx9d1mwwahnds31a7nlvjbi9zr-bash-4.4-p23/bin/bash"
/nix/store/p0h32d0wcvfj5s0fw19j47qs6cl86ahh-testssl.sh-2.9.5-7
```
