From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {cc,bintools}-wrapper: fix removal of unsupported hardening flags
Date: Sat, 14 Apr 2018 17:45:35 +0000
Message-ID: <38941.c381346951@nixpkgs.nixlore.dev>
In-Reply-To: <38941@nixpkgs.nixlore.dev>
References: <38941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38941#issuecomment-381346951
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38941&attempt_id=42d66bb7-f311-49fa-8147-1cb6a38dcda0)

Attempted: stdenv.__bootPackages.stdenv.__bootPackages.stdenv.__bootPackages.stdenv.__bootPackages.binutils

Partial log (click to expand)
```
building '/nix/store/yl5brqial68pmk99fh3sxc591i51j1j7-binutils-wrapper-2.30.drv'...
unpacking sources
patching sources
configuring
no configure script, doing nothing
installing
post-installation fixup
checking for references to /build in /nix/store/kbwd3n1wvimd86bnpkbb7ma68ldfyrws-binutils-wrapper-2.30...
Using dynamic linker: '/nix/store/fx00n1d1s16rrlir6n7pb3ip7wkqxx0f-bootstrap-stage0-glibc/lib/ld-linux-x86-64.so.2'
/nix/store/kbwd3n1wvimd86bnpkbb7ma68ldfyrws-binutils-wrapper-2.30
```
