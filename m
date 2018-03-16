From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update R and its packages
Date: Fri, 16 Mar 2018 16:43:09 +0000
Message-ID: <37180.c373773272@nixpkgs.nixlore.dev>
In-Reply-To: <37180@nixpkgs.nixlore.dev>
References: <37180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37180#issuecomment-373773272
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37180&attempt_id=da9d9248-ddf1-4cc9-b964-c40dfc8c30f0)

Attempted: R

Partial log (click to expand)
```
shrinking /nix/store/b9gzbp45n1amav7ih5q4y1dgx82y90lp-R-3.4.4/lib/R/lib/libR.so
shrinking /nix/store/b9gzbp45n1amav7ih5q4y1dgx82y90lp-R-3.4.4/lib/R/modules/lapack.so
shrinking /nix/store/b9gzbp45n1amav7ih5q4y1dgx82y90lp-R-3.4.4/lib/R/modules/R_X11.so
shrinking /nix/store/b9gzbp45n1amav7ih5q4y1dgx82y90lp-R-3.4.4/lib/R/modules/R_de.so
shrinking /nix/store/b9gzbp45n1amav7ih5q4y1dgx82y90lp-R-3.4.4/lib/R/modules/internet.so
gzipping man pages under /nix/store/b9gzbp45n1amav7ih5q4y1dgx82y90lp-R-3.4.4/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/b9gzbp45n1amav7ih5q4y1dgx82y90lp-R-3.4.4/lib  /nix/store/b9gzbp45n1amav7ih5q4y1dgx82y90lp-R-3.4.4/bin 
patching script interpreter paths in /nix/store/b9gzbp45n1amav7ih5q4y1dgx82y90lp-R-3.4.4
checking for references to /tmp/nix-build-R-3.4.4.drv-0 in /nix/store/b9gzbp45n1amav7ih5q4y1dgx82y90lp-R-3.4.4...
```
