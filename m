From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feh: 2.28 -> 2.28.1
Date: Sat, 10 Nov 2018 04:24:57 +0000
Message-ID: <50120.c437557246@nixpkgs.nixlore.dev>
In-Reply-To: <50120@nixpkgs.nixlore.dev>
References: <50120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50120#issuecomment-437557246
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50120&attempt_id=50d69ce3-ed35-4d26-86c7-c9e766de80b6)

Attempted: feh

Partial log (click to expand)
```
rmdir: failed to remove '/nix/store/q24h5wp4m9zf4hvbm0nqdw8hiigncy05-feh-2.28.1/share': Directory not empty
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/q24h5wp4m9zf4hvbm0nqdw8hiigncy05-feh-2.28.1/bin
patching script interpreter paths in /nix/store/q24h5wp4m9zf4hvbm0nqdw8hiigncy05-feh-2.28.1
gzipping man pages under /nix/store/7rhnvfvb1aksrsgb5d7bbrnwl1b5dngd-feh-2.28.1-man/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/7rhnvfvb1aksrsgb5d7bbrnwl1b5dngd-feh-2.28.1-man
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/2yhz0hx3l4651kkpfwghbpacn4xp2g3d-feh-2.28.1-doc
/nix/store/q24h5wp4m9zf4hvbm0nqdw8hiigncy05-feh-2.28.1
```
