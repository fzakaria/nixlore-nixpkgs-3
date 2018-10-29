From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmrconfig: 2018-10-20 -> 2018-10-29
Date: Mon, 29 Oct 2018 19:21:55 +0000
Message-ID: <49419.c434045040@nixpkgs.nixlore.dev>
In-Reply-To: <49419@nixpkgs.nixlore.dev>
References: <49419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49419#issuecomment-434045040
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49419&attempt_id=46a52f5a-747f-4b30-a280-3327dcb6d91d)

Attempted: dmrconfig

Partial log (click to expand)
```
install flags: SHELL=/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash install
install -c -s dmrconfig /nix/store/p7b7frhd7rz2ad2khh4gnl6pc00cby36-dmrconfig-2018-10-29/bin/dmrconfig
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/p7b7frhd7rz2ad2khh4gnl6pc00cby36-dmrconfig-2018-10-29
shrinking /nix/store/p7b7frhd7rz2ad2khh4gnl6pc00cby36-dmrconfig-2018-10-29/bin/dmrconfig
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/p7b7frhd7rz2ad2khh4gnl6pc00cby36-dmrconfig-2018-10-29/bin
patching script interpreter paths in /nix/store/p7b7frhd7rz2ad2khh4gnl6pc00cby36-dmrconfig-2018-10-29
checking for references to /build in /nix/store/p7b7frhd7rz2ad2khh4gnl6pc00cby36-dmrconfig-2018-10-29...
/nix/store/p7b7frhd7rz2ad2khh4gnl6pc00cby36-dmrconfig-2018-10-29
```
