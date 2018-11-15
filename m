From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] solc: 0.4.25 -> 0.5.0
Date: Thu, 15 Nov 2018 21:51:42 +0000
Message-ID: <50324.c439203370@nixpkgs.nixlore.dev>
In-Reply-To: <50324@nixpkgs.nixlore.dev>
References: <50324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50324#issuecomment-439203370
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50324&attempt_id=634369bc-40c1-4b36-ac67-76b2f55f1ccb)

Attempted: solc

Partial log (click to expand)
```
-- Installing: /nix/store/yzzmqzrj020v46dqlra0c3h4xiifr3kb-solc-0.5.0/lib/libsolidity.dylib
-- Installing: /nix/store/yzzmqzrj020v46dqlra0c3h4xiifr3kb-solc-0.5.0/bin/solc
-- Installing: /nix/store/yzzmqzrj020v46dqlra0c3h4xiifr3kb-solc-0.5.0/lib/liblll.dylib
-- Installing: /nix/store/yzzmqzrj020v46dqlra0c3h4xiifr3kb-solc-0.5.0/bin/lllc
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/yzzmqzrj020v46dqlra0c3h4xiifr3kb-solc-0.5.0/lib  /nix/store/yzzmqzrj020v46dqlra0c3h4xiifr3kb-solc-0.5.0/bin
patching script interpreter paths in /nix/store/yzzmqzrj020v46dqlra0c3h4xiifr3kb-solc-0.5.0
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/48f1y9qkkmm3d7byb1zr1d2rlx07v0rm-solc-0.5.0-dev
```
