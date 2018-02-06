From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mu: 0.9.18 -> 1.0
Date: Tue, 06 Feb 2018 21:33:59 +0000
Message-ID: <34633.c363572037@nixpkgs.nixlore.dev>
In-Reply-To: <34633@nixpkgs.nixlore.dev>
References: <34633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34633#issuecomment-363572037
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34633&attempt_id=69f2c4ef-c6d2-4ea2-b2d7-43d8a2c7ab55)

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hbygqw2d0wcbijb1dgq61bfqgfky5c18-mu-1.0
shrinking /nix/store/hbygqw2d0wcbijb1dgq61bfqgfky5c18-mu-1.0/bin/mu
gzipping man pages under /nix/store/hbygqw2d0wcbijb1dgq61bfqgfky5c18-mu-1.0/share/man/
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/hbygqw2d0wcbijb1dgq61bfqgfky5c18-mu-1.0/bin
patching script interpreter paths in /nix/store/hbygqw2d0wcbijb1dgq61bfqgfky5c18-mu-1.0
checking for references to /build in /nix/store/hbygqw2d0wcbijb1dgq61bfqgfky5c18-mu-1.0...
/nix/store/hbygqw2d0wcbijb1dgq61bfqgfky5c18-mu-1.0
```
