From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nnn: 1.8 -> 1.9
Date: Fri, 17 Aug 2018 03:51:35 +0000
Message-ID: <45177.c413750121@nixpkgs.nixlore.dev>
In-Reply-To: <45177@nixpkgs.nixlore.dev>
References: <45177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45177#issuecomment-413750121
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45177&attempt_id=4cdcc832-cb35-4190-ba30-6ad021ab5c9f)

Attempted: nnn

Partial log (click to expand)
```
install -m 0755 -d /nix/store/52hhis85h0m5kn9wgsx6wzy1iqv76a83-nnn-1.9/share/man/man1
install -m 0644 nnn.1 /nix/store/52hhis85h0m5kn9wgsx6wzy1iqv76a83-nnn-1.9/share/man/man1
install -m 0644 nlay.1 /nix/store/52hhis85h0m5kn9wgsx6wzy1iqv76a83-nnn-1.9/share/man/man1
post-installation fixup
gzipping man pages under /nix/store/52hhis85h0m5kn9wgsx6wzy1iqv76a83-nnn-1.9/share/man/
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/52hhis85h0m5kn9wgsx6wzy1iqv76a83-nnn-1.9/bin
patching script interpreter paths in /nix/store/52hhis85h0m5kn9wgsx6wzy1iqv76a83-nnn-1.9
/nix/store/52hhis85h0m5kn9wgsx6wzy1iqv76a83-nnn-1.9/bin/nlay: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/hp9yq2m1i066irvasv20zr2lmj54fk9h-bash-4.4-p23/bin/bash"
/nix/store/52hhis85h0m5kn9wgsx6wzy1iqv76a83-nnn-1.9
```
