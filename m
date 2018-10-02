From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] twa: 1.3.1 -> 1.5.1
Date: Tue, 02 Oct 2018 18:53:43 +0000
Message-ID: <47675.c426390005@nixpkgs.nixlore.dev>
In-Reply-To: <47675@nixpkgs.nixlore.dev>
References: <47675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47675#issuecomment-426390005
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47675&attempt_id=7bac072d-467a-44de-bfea-227f24755652)

Attempted: twa

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/w2cq5cvm2c0hhh0binkka0w9spdjmkhw-twa-1.5.1
gzipping man pages under /nix/store/w2cq5cvm2c0hhh0binkka0w9spdjmkhw-twa-1.5.1/share/man/
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w2cq5cvm2c0hhh0binkka0w9spdjmkhw-twa-1.5.1/bin
patching script interpreter paths in /nix/store/w2cq5cvm2c0hhh0binkka0w9spdjmkhw-twa-1.5.1
/nix/store/w2cq5cvm2c0hhh0binkka0w9spdjmkhw-twa-1.5.1/bin/tscore: interpreter directive changed from "/usr/bin/awk -f" to "/nix/store/9vq324wqxim79g78vhj0q0kiwz19l8cf-gawk-4.2.1/bin/awk -f"
/nix/store/w2cq5cvm2c0hhh0binkka0w9spdjmkhw-twa-1.5.1/bin/.twa-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/w2cq5cvm2c0hhh0binkka0w9spdjmkhw-twa-1.5.1...
/nix/store/w2cq5cvm2c0hhh0binkka0w9spdjmkhw-twa-1.5.1
```
