From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drumkv1: 0.8.6 -> 0.9.0
Date: Fri, 16 Mar 2018 14:40:22 +0000
Message-ID: <37175.c373733816@nixpkgs.nixlore.dev>
In-Reply-To: <37175@nixpkgs.nixlore.dev>
References: <37175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37175#issuecomment-373733816
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37175&attempt_id=c3d939f3-cf94-422d-b89c-90efa197231d)

Attempted: drumkv1

Partial log (click to expand)
```
shrinking /nix/store/an15ybvqbh12vslgbsv3422mjkvcvsws-drumkv1-0.9.0/lib/lv2/drumkv1.lv2/drumkv1.so
shrinking /nix/store/an15ybvqbh12vslgbsv3422mjkvcvsws-drumkv1-0.9.0/lib/libdrumkv1_ui.so.0.9.0
shrinking /nix/store/an15ybvqbh12vslgbsv3422mjkvcvsws-drumkv1-0.9.0/lib/libdrumkv1.so.0.9.0
gzipping man pages under /nix/store/an15ybvqbh12vslgbsv3422mjkvcvsws-drumkv1-0.9.0/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/an15ybvqbh12vslgbsv3422mjkvcvsws-drumkv1-0.9.0/lib  /nix/store/an15ybvqbh12vslgbsv3422mjkvcvsws-drumkv1-0.9.0/bin 
patching script interpreter paths in /nix/store/an15ybvqbh12vslgbsv3422mjkvcvsws-drumkv1-0.9.0
checking for references to /tmp/nix-build-drumkv1-0.9.0.drv-0 in /nix/store/an15ybvqbh12vslgbsv3422mjkvcvsws-drumkv1-0.9.0...
postPatchMkspecs
/nix/store/an15ybvqbh12vslgbsv3422mjkvcvsws-drumkv1-0.9.0
```
