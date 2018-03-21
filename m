From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.xinit: 1.3.4 -> 1.4.0
Date: Wed, 21 Mar 2018 15:35:44 +0000
Message-ID: <37575.c374981955@nixpkgs.nixlore.dev>
In-Reply-To: <37575@nixpkgs.nixlore.dev>
References: <37575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37575#issuecomment-374981955
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37575&attempt_id=24352600-55e5-40bb-8ffa-8370e7080037)

Attempted: xorg.xinit

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rdiiaf4y9a1a0mx5gyij4411i7dd8ap5-xinit-1.4.0
shrinking /nix/store/rdiiaf4y9a1a0mx5gyij4411i7dd8ap5-xinit-1.4.0/bin/xinit
gzipping man pages under /nix/store/rdiiaf4y9a1a0mx5gyij4411i7dd8ap5-xinit-1.4.0/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/rdiiaf4y9a1a0mx5gyij4411i7dd8ap5-xinit-1.4.0/bin
patching script interpreter paths in /nix/store/rdiiaf4y9a1a0mx5gyij4411i7dd8ap5-xinit-1.4.0
/nix/store/rdiiaf4y9a1a0mx5gyij4411i7dd8ap5-xinit-1.4.0/bin/startx: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/rdiiaf4y9a1a0mx5gyij4411i7dd8ap5-xinit-1.4.0...
/nix/store/rdiiaf4y9a1a0mx5gyij4411i7dd8ap5-xinit-1.4.0
```
