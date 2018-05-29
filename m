From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.transcrypt: 1.0.3 -> 1.1.0
Date: Tue, 29 May 2018 23:40:05 +0000
Message-ID: <41231.c392982558@nixpkgs.nixlore.dev>
In-Reply-To: <41231@nixpkgs.nixlore.dev>
References: <41231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41231#issuecomment-392982558
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41231&attempt_id=46d4b994-0c87-40a9-950d-da4efabbc7e8)

Attempted: gitAndTools.transcrypt

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ivpml94mnzdwcipf4pq4p5vbayqwyp6a-transcrypt-1.1.0
gzipping man pages under /nix/store/ivpml94mnzdwcipf4pq4p5vbayqwyp6a-transcrypt-1.1.0/share/man/
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ivpml94mnzdwcipf4pq4p5vbayqwyp6a-transcrypt-1.1.0/bin
patching script interpreter paths in /nix/store/ivpml94mnzdwcipf4pq4p5vbayqwyp6a-transcrypt-1.1.0
/nix/store/ivpml94mnzdwcipf4pq4p5vbayqwyp6a-transcrypt-1.1.0/bin/.transcrypt-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/ivpml94mnzdwcipf4pq4p5vbayqwyp6a-transcrypt-1.1.0...
/nix/store/ivpml94mnzdwcipf4pq4p5vbayqwyp6a-transcrypt-1.1.0
```
