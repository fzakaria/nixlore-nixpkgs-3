From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] z88dk: init at unstable-2018-02-20
Date: Tue, 20 Feb 2018 21:39:42 +0000
Message-ID: <35244.c367129242@nixpkgs.nixlore.dev>
In-Reply-To: <35244@nixpkgs.nixlore.dev>
References: <35244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35244#issuecomment-367129242
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35244&attempt_id=1ef0781b-14a6-4b55-8325-446685889582)

Partial log (click to expand)
```
shrinking /nix/store/cjk7cmip12pkipf0c2wbv70lld2c5g3n-z88dk-20180217/bin/z88dk-lstmanip
shrinking /nix/store/cjk7cmip12pkipf0c2wbv70lld2c5g3n-z88dk-20180217/bin/zcc
shrinking /nix/store/cjk7cmip12pkipf0c2wbv70lld2c5g3n-z88dk-20180217/bin/z80asm
shrinking /nix/store/cjk7cmip12pkipf0c2wbv70lld2c5g3n-z88dk-20180217/bin/z80svg
shrinking /nix/store/cjk7cmip12pkipf0c2wbv70lld2c5g3n-z88dk-20180217/bin/z88dk-lib
strip is /nix/store/adidfx4pa7vmvby0gjqqmiwg2x49yr27-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/cjk7cmip12pkipf0c2wbv70lld2c5g3n-z88dk-20180217/bin 
patching script interpreter paths in /nix/store/cjk7cmip12pkipf0c2wbv70lld2c5g3n-z88dk-20180217
checking for references to /tmp/nix-build-z88dk-20180217.drv-0 in /nix/store/cjk7cmip12pkipf0c2wbv70lld2c5g3n-z88dk-20180217...
/nix/store/cjk7cmip12pkipf0c2wbv70lld2c5g3n-z88dk-20180217
```
