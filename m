From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termite: 13 -> 14
Date: Wed, 14 Nov 2018 18:50:10 +0000
Message-ID: <50358.c438775093@nixpkgs.nixlore.dev>
In-Reply-To: <50358@nixpkgs.nixlore.dev>
References: <50358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50358#issuecomment-438775093
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50358&attempt_id=e5cf7690-f1eb-4b4c-9279-aa6549ff6f33)

Attempted: termite

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
Wrapping program /nix/store/mz64kc1njys44v5h7qxil4x9mbf3g9k7-termite-14/bin/termite
gzipping man pages under /nix/store/mz64kc1njys44v5h7qxil4x9mbf3g9k7-termite-14/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/mz64kc1njys44v5h7qxil4x9mbf3g9k7-termite-14/bin
patching script interpreter paths in /nix/store/mz64kc1njys44v5h7qxil4x9mbf3g9k7-termite-14
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/p8n2ah4finiacvn2zp126xpaa6vzyrir-termite-14-terminfo
/nix/store/mz64kc1njys44v5h7qxil4x9mbf3g9k7-termite-14
```
