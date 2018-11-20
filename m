From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babeld: 1.8.3 -> 1.8.4
Date: Tue, 20 Nov 2018 03:54:46 +0000
Message-ID: <50825.c440129161@nixpkgs.nixlore.dev>
In-Reply-To: <50825@nixpkgs.nixlore.dev>
References: <50825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50825#issuecomment-440129161
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50825&attempt_id=139b78cd-fd5c-48b7-bfab-12064e4d561c)

Attempted: babeld

Partial log (click to expand)
```
cp -f babeld.man /nix/store/257mqx2h1hr1wlf26znxcvwsqp28i93h-babeld-1.8.4/share/man/man8/babeld.8
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/257mqx2h1hr1wlf26znxcvwsqp28i93h-babeld-1.8.4
shrinking /nix/store/257mqx2h1hr1wlf26znxcvwsqp28i93h-babeld-1.8.4/bin/babeld
gzipping man pages under /nix/store/257mqx2h1hr1wlf26znxcvwsqp28i93h-babeld-1.8.4/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/257mqx2h1hr1wlf26znxcvwsqp28i93h-babeld-1.8.4/bin
patching script interpreter paths in /nix/store/257mqx2h1hr1wlf26znxcvwsqp28i93h-babeld-1.8.4
checking for references to /build in /nix/store/257mqx2h1hr1wlf26znxcvwsqp28i93h-babeld-1.8.4...
/nix/store/257mqx2h1hr1wlf26znxcvwsqp28i93h-babeld-1.8.4
```
