From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] confuse: 2.7 -> 3.2.1
Date: Fri, 30 Mar 2018 05:00:45 +0000
Message-ID: <38103.c377445588@nixpkgs.nixlore.dev>
In-Reply-To: <38103@nixpkgs.nixlore.dev>
References: <38103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38103#issuecomment-377445588
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38103&attempt_id=e102e776-9b5b-4bbe-b3af-7d929991123f)

Attempted: confuse

Partial log (click to expand)
```
 /nix/store/ix13lzspi4vdn4wyn91l8vjl2dsfn0wa-coreutils-8.29/bin/install -c -m 644 README.md AUTHORS LICENSE ChangeLog.md '/nix/store/w1935scfakk48ldxhlc70pj3y2wqbw2r-confuse-3.2.1/share/doc/confuse'
 /nix/store/ix13lzspi4vdn4wyn91l8vjl2dsfn0wa-coreutils-8.29/bin/mkdir -p '/nix/store/w1935scfakk48ldxhlc70pj3y2wqbw2r-confuse-3.2.1/lib/pkgconfig'
 /nix/store/ix13lzspi4vdn4wyn91l8vjl2dsfn0wa-coreutils-8.29/bin/install -c -m 644 libconfuse.pc '/nix/store/w1935scfakk48ldxhlc70pj3y2wqbw2r-confuse-3.2.1/lib/pkgconfig'
make[2]: Leaving directory '/private/tmp/nix-build-confuse-3.2.1.drv-0/confuse-3.2.1'
make[1]: Leaving directory '/private/tmp/nix-build-confuse-3.2.1.drv-0/confuse-3.2.1'
post-installation fixup
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/w1935scfakk48ldxhlc70pj3y2wqbw2r-confuse-3.2.1/lib
patching script interpreter paths in /nix/store/w1935scfakk48ldxhlc70pj3y2wqbw2r-confuse-3.2.1
/nix/store/w1935scfakk48ldxhlc70pj3y2wqbw2r-confuse-3.2.1
```
