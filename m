From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.xkbcomp: 1.4.0 -> 1.4.1
Date: Wed, 21 Mar 2018 15:48:51 +0000
Message-ID: <37577.c374987758@nixpkgs.nixlore.dev>
In-Reply-To: <37577@nixpkgs.nixlore.dev>
References: <37577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37577#issuecomment-374987758
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37577&attempt_id=5283c333-3986-4263-869c-476fda28ba1b)

Attempted: xorg.xkbcomp

Partial log (click to expand)
```
propagating requisites
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1qni9hsxdrbnsf6b2zxs0dgk6ffq1cmg-xkbcomp-1.4.1
shrinking /nix/store/1qni9hsxdrbnsf6b2zxs0dgk6ffq1cmg-xkbcomp-1.4.1/bin/xkbcomp
gzipping man pages under /nix/store/1qni9hsxdrbnsf6b2zxs0dgk6ffq1cmg-xkbcomp-1.4.1/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/1qni9hsxdrbnsf6b2zxs0dgk6ffq1cmg-xkbcomp-1.4.1/lib  /nix/store/1qni9hsxdrbnsf6b2zxs0dgk6ffq1cmg-xkbcomp-1.4.1/bin
patching script interpreter paths in /nix/store/1qni9hsxdrbnsf6b2zxs0dgk6ffq1cmg-xkbcomp-1.4.1
checking for references to /build in /nix/store/1qni9hsxdrbnsf6b2zxs0dgk6ffq1cmg-xkbcomp-1.4.1...
/nix/store/1qni9hsxdrbnsf6b2zxs0dgk6ffq1cmg-xkbcomp-1.4.1
```
