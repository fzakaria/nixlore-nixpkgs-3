From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.twm: 1.0.9 -> 1.0.10
Date: Wed, 21 Mar 2018 13:53:37 +0000
Message-ID: <37550.c374944187@nixpkgs.nixlore.dev>
In-Reply-To: <37550@nixpkgs.nixlore.dev>
References: <37550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37550#issuecomment-374944187
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37550&attempt_id=4ee4936c-5341-4b32-9e4e-dafb1c8fdb22)

Attempted: xorg.twm

Partial log (click to expand)
```
propagating requisites
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dcancv4m8dh1r0r6x6sqjwb6zsc5ajbf-twm-1.0.10
shrinking /nix/store/dcancv4m8dh1r0r6x6sqjwb6zsc5ajbf-twm-1.0.10/bin/twm
gzipping man pages under /nix/store/dcancv4m8dh1r0r6x6sqjwb6zsc5ajbf-twm-1.0.10/share/man/
strip is /nix/store/5x9nfqa9sxj1dr9z8ln8sy9q6mhkkcqs-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/dcancv4m8dh1r0r6x6sqjwb6zsc5ajbf-twm-1.0.10/bin
patching script interpreter paths in /nix/store/dcancv4m8dh1r0r6x6sqjwb6zsc5ajbf-twm-1.0.10
checking for references to /tmp/nix-build-twm-1.0.10.drv-0 in /nix/store/dcancv4m8dh1r0r6x6sqjwb6zsc5ajbf-twm-1.0.10...
/nix/store/dcancv4m8dh1r0r6x6sqjwb6zsc5ajbf-twm-1.0.10
```
