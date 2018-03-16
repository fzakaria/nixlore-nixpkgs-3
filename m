From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eccodes: 2.6.0 -> 2.7.0
Date: Fri, 16 Mar 2018 14:59:10 +0000
Message-ID: <37176.c373739742@nixpkgs.nixlore.dev>
In-Reply-To: <37176@nixpkgs.nixlore.dev>
References: <37176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37176#issuecomment-373739742
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37176&attempt_id=7b370ab7-1820-48e4-a5c1-4ff4780388d4)

Attempted: eccodes

Partial log (click to expand)
```
shrinking /nix/store/bfvhxcjlapkmg74v72z65csmqbpdy3fx-eccodes-2.7.0/bin/grib_copy
shrinking /nix/store/bfvhxcjlapkmg74v72z65csmqbpdy3fx-eccodes-2.7.0/bin/metar_compare
shrinking /nix/store/bfvhxcjlapkmg74v72z65csmqbpdy3fx-eccodes-2.7.0/lib/libeccodes.so
shrinking /nix/store/bfvhxcjlapkmg74v72z65csmqbpdy3fx-eccodes-2.7.0/lib/libeccodes_f90.so
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/bfvhxcjlapkmg74v72z65csmqbpdy3fx-eccodes-2.7.0/lib  /nix/store/bfvhxcjlapkmg74v72z65csmqbpdy3fx-eccodes-2.7.0/bin
patching script interpreter paths in /nix/store/bfvhxcjlapkmg74v72z65csmqbpdy3fx-eccodes-2.7.0
/nix/store/bfvhxcjlapkmg74v72z65csmqbpdy3fx-eccodes-2.7.0/bin/bufr_filter: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/bfvhxcjlapkmg74v72z65csmqbpdy3fx-eccodes-2.7.0...
/nix/store/bfvhxcjlapkmg74v72z65csmqbpdy3fx-eccodes-2.7.0
```
