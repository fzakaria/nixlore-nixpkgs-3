From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lean: 3.3.0 -> 3.4.1
Date: Mon, 07 May 2018 09:44:42 +0000
Message-ID: <40093.c387014655@nixpkgs.nixlore.dev>
In-Reply-To: <40093@nixpkgs.nixlore.dev>
References: <40093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40093#issuecomment-387014655
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40093&attempt_id=bc3b76b1-c53f-4e20-b4fc-0121ee26aeee)

Attempted: lean

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7pby201pk2qy1qs4kgvv92qns4i8njnr-lean-3.4.1
shrinking /nix/store/7pby201pk2qy1qs4kgvv92qns4i8njnr-lean-3.4.1/bin/lean
shrinking /nix/store/7pby201pk2qy1qs4kgvv92qns4i8njnr-lean-3.4.1/bin/leanchecker
shrinking /nix/store/7pby201pk2qy1qs4kgvv92qns4i8njnr-lean-3.4.1/lib/libleanshared.so
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7pby201pk2qy1qs4kgvv92qns4i8njnr-lean-3.4.1/lib  /nix/store/7pby201pk2qy1qs4kgvv92qns4i8njnr-lean-3.4.1/bin
patching script interpreter paths in /nix/store/7pby201pk2qy1qs4kgvv92qns4i8njnr-lean-3.4.1
/nix/store/7pby201pk2qy1qs4kgvv92qns4i8njnr-lean-3.4.1/bin/leanpkg: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/7pby201pk2qy1qs4kgvv92qns4i8njnr-lean-3.4.1...
```
