From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poppler_min: 0.61.0 -> 0.65.0
Date: Thu, 14 Jun 2018 06:54:06 +0000
Message-ID: <41973.c397191092@nixpkgs.nixlore.dev>
In-Reply-To: <41973@nixpkgs.nixlore.dev>
References: <41973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41973#issuecomment-397191092
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41973&attempt_id=6f0b81d8-f1e9-4a13-a348-692fe75f51f0)

Attempted: poppler_min

Partial log (click to expand)
```
Moving /nix/store/w2ix1hxdkf08dmidgbac5mrr9fi7jz33-poppler-min-0.65.0/lib/pkgconfig to /nix/store/ha4wpngkc4fs6awk5lnwd95ia0bcsr0b-poppler-min-0.65.0-dev/lib/pkgconfig
rmdir: failed to remove '/nix/store/w2ix1hxdkf08dmidgbac5mrr9fi7jz33-poppler-min-0.65.0/lib': Directory not empty
Patching '/nix/store/ha4wpngkc4fs6awk5lnwd95ia0bcsr0b-poppler-min-0.65.0-dev/lib/pkgconfig/poppler-splash.pc' includedir to output /nix/store/ha4wpngkc4fs6awk5lnwd95ia0bcsr0b-poppler-min-0.65.0-dev
Patching '/nix/store/ha4wpngkc4fs6awk5lnwd95ia0bcsr0b-poppler-min-0.65.0-dev/lib/pkgconfig/poppler.pc' includedir to output /nix/store/ha4wpngkc4fs6awk5lnwd95ia0bcsr0b-poppler-min-0.65.0-dev
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/w2ix1hxdkf08dmidgbac5mrr9fi7jz33-poppler-min-0.65.0/lib
patching script interpreter paths in /nix/store/w2ix1hxdkf08dmidgbac5mrr9fi7jz33-poppler-min-0.65.0
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ha4wpngkc4fs6awk5lnwd95ia0bcsr0b-poppler-min-0.65.0-dev/lib
patching script interpreter paths in /nix/store/ha4wpngkc4fs6awk5lnwd95ia0bcsr0b-poppler-min-0.65.0-dev
```
