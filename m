From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] veracrypt: 1.22 -> 1.23 / truecrypt: remove and alias to veracrypt
Date: Wed, 24 Oct 2018 19:46:18 +0000
Message-ID: <49074.c432802492@nixpkgs.nixlore.dev>
In-Reply-To: <49074@nixpkgs.nixlore.dev>
References: <49074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49074#issuecomment-432802492
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49074&attempt_id=61fe06d3-f41b-4ba7-9c65-f57d36926541)

Attempted: veracrypt

Partial log (click to expand)
```
Linking veracrypt
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sbanv44bmij03xrbiql6f7lg18511b6x-veracrypt-1.23
shrinking /nix/store/sbanv44bmij03xrbiql6f7lg18511b6x-veracrypt-1.23/bin/veracrypt
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sbanv44bmij03xrbiql6f7lg18511b6x-veracrypt-1.23/bin
patching script interpreter paths in /nix/store/sbanv44bmij03xrbiql6f7lg18511b6x-veracrypt-1.23
checking for references to /build in /nix/store/sbanv44bmij03xrbiql6f7lg18511b6x-veracrypt-1.23...
/nix/store/sbanv44bmij03xrbiql6f7lg18511b6x-veracrypt-1.23
```
