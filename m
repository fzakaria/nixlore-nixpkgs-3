From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krita: 4.0.0 -> 4.0.1
Date: Wed, 11 Apr 2018 05:55:19 +0000
Message-ID: <38723.c380335997@nixpkgs.nixlore.dev>
In-Reply-To: <38723@nixpkgs.nixlore.dev>
References: <38723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38723#issuecomment-380335997
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38723&attempt_id=d0c09578-3a50-46d4-8940-1bab3cc94c9b)

Attempted: krita

Partial log (click to expand)
```
shrinking /nix/store/5n5zy1944sd00lablmvqcqyp4w1b2sy9-krita-4.0.1/lib/libkritatextlayout.so.16.0.0
shrinking /nix/store/5n5zy1944sd00lablmvqcqyp4w1b2sy9-krita-4.0.1/lib/libkritatext.so.16.0.0
shrinking /nix/store/5n5zy1944sd00lablmvqcqyp4w1b2sy9-krita-4.0.1/lib/libkritalibkra.so.16.0.0
shrinking /nix/store/5n5zy1944sd00lablmvqcqyp4w1b2sy9-krita-4.0.1/lib/libkritalibpaintop.so.16.0.0
shrinking /nix/store/5n5zy1944sd00lablmvqcqyp4w1b2sy9-krita-4.0.1/bin/krita
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5n5zy1944sd00lablmvqcqyp4w1b2sy9-krita-4.0.1/lib  /nix/store/5n5zy1944sd00lablmvqcqyp4w1b2sy9-krita-4.0.1/bin
patching script interpreter paths in /nix/store/5n5zy1944sd00lablmvqcqyp4w1b2sy9-krita-4.0.1
checking for references to /build in /nix/store/5n5zy1944sd00lablmvqcqyp4w1b2sy9-krita-4.0.1...
postPatchMkspecs
```
