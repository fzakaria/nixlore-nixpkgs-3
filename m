From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] watchexec: fix darwin build
Date: Sat, 27 Oct 2018 18:35:35 +0000
Message-ID: <49284.c433644793@nixpkgs.nixlore.dev>
In-Reply-To: <49284@nixpkgs.nixlore.dev>
References: <49284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49284#issuecomment-433644793
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49284&attempt_id=6897d1f7-3da5-45b5-94fa-2f95f77c33fd)

Attempted: watchexec

Partial log (click to expand)
```

installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vp1inb1iicqnl8ddw84izwripmm070fr-watchexec-1.9.0
shrinking /nix/store/vp1inb1iicqnl8ddw84izwripmm070fr-watchexec-1.9.0/bin/watchexec
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vp1inb1iicqnl8ddw84izwripmm070fr-watchexec-1.9.0/bin
patching script interpreter paths in /nix/store/vp1inb1iicqnl8ddw84izwripmm070fr-watchexec-1.9.0
checking for references to /build in /nix/store/vp1inb1iicqnl8ddw84izwripmm070fr-watchexec-1.9.0...
/nix/store/vp1inb1iicqnl8ddw84izwripmm070fr-watchexec-1.9.0
```
