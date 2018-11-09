From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocamlbuild: 0.12.0 -> 0.13.1
Date: Fri, 09 Nov 2018 15:43:45 +0000
Message-ID: <50025.c437399187@nixpkgs.nixlore.dev>
In-Reply-To: <50025@nixpkgs.nixlore.dev>
References: <50025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50025#issuecomment-437399187
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50025&attempt_id=b409e354-0c84-459d-a9b7-8dd4e89c220b)

Attempted: abella, acgtk, beluga, coccinelle

The following builds were skipped because they don't evaluate on x86_64-linux: alt-ergo

Partial log (click to expand)
```
shrinking /nix/store/xv18r3hs210ab4fpg4nbyz1hcn096y9p-acgtk-1.5.0/lib/ocaml/4.06.1/site-lib/acgtkLib/utilsLib/utilsLib.cmxs
shrinking /nix/store/xv18r3hs210ab4fpg4nbyz1hcn096y9p-acgtk-1.5.0/lib/ocaml/4.06.1/site-lib/acgtkLib/acgData/acgData.cmxs
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xv18r3hs210ab4fpg4nbyz1hcn096y9p-acgtk-1.5.0/lib  /nix/store/xv18r3hs210ab4fpg4nbyz1hcn096y9p-acgtk-1.5.0/bin
patching script interpreter paths in /nix/store/xv18r3hs210ab4fpg4nbyz1hcn096y9p-acgtk-1.5.0
checking for references to /build in /nix/store/xv18r3hs210ab4fpg4nbyz1hcn096y9p-acgtk-1.5.0...
/nix/store/5588mhn86rrvxiab43n4c6np62y8g0dy-abella-2.0.5
/nix/store/xv18r3hs210ab4fpg4nbyz1hcn096y9p-acgtk-1.5.0
/nix/store/3ki3lndqd7giww3w231sy2154sv3fbs6-beluga-20180403
/nix/store/7ngnrq6frhm4pmiincx5n1iahmrzf1n0-coccinelle-1.0.6
```
