From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.xkbcomp: 1.4.0 -> 1.4.1
Date: Wed, 21 Mar 2018 15:48:55 +0000
Message-ID: <37577.c374987785@nixpkgs.nixlore.dev>
In-Reply-To: <37577@nixpkgs.nixlore.dev>
References: <37577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37577#issuecomment-374987785
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37577&attempt_id=07c01711-d24e-4cd9-b016-19d622ca29b4)

Attempted: xorg.xkbcomp

Partial log (click to expand)
```
propagating requisites
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/b66ppm2l68njvhc39dwcrx0bw70kzlsx-xkbcomp-1.4.1
shrinking /nix/store/b66ppm2l68njvhc39dwcrx0bw70kzlsx-xkbcomp-1.4.1/bin/xkbcomp
gzipping man pages under /nix/store/b66ppm2l68njvhc39dwcrx0bw70kzlsx-xkbcomp-1.4.1/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/b66ppm2l68njvhc39dwcrx0bw70kzlsx-xkbcomp-1.4.1/lib  /nix/store/b66ppm2l68njvhc39dwcrx0bw70kzlsx-xkbcomp-1.4.1/bin
patching script interpreter paths in /nix/store/b66ppm2l68njvhc39dwcrx0bw70kzlsx-xkbcomp-1.4.1
checking for references to /build in /nix/store/b66ppm2l68njvhc39dwcrx0bw70kzlsx-xkbcomp-1.4.1...
/nix/store/b66ppm2l68njvhc39dwcrx0bw70kzlsx-xkbcomp-1.4.1
```
