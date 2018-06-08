From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harfbuzz-icu: 1.7.6 -> 1.8.0
Date: Fri, 08 Jun 2018 14:07:22 +0000
Message-ID: <41690.c395771896@nixpkgs.nixlore.dev>
In-Reply-To: <41690@nixpkgs.nixlore.dev>
References: <41690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41690#issuecomment-395771896
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41690&attempt_id=fd687a98-bd41-461c-b98b-311b19610036)

Attempted: harfbuzz-icu

Partial log (click to expand)
```
Patching '/nix/store/m9df9bwjb65v7azml9swdfavcalqb9dz-harfbuzz-icu-1.8.0-dev/lib/pkgconfig/harfbuzz-icu.pc' includedir to output /nix/store/m9df9bwjb65v7azml9swdfavcalqb9dz-harfbuzz-icu-1.8.0-dev
Patching '/nix/store/m9df9bwjb65v7azml9swdfavcalqb9dz-harfbuzz-icu-1.8.0-dev/lib/pkgconfig/harfbuzz-subset.pc' includedir to output /nix/store/m9df9bwjb65v7azml9swdfavcalqb9dz-harfbuzz-icu-1.8.0-dev
Patching '/nix/store/m9df9bwjb65v7azml9swdfavcalqb9dz-harfbuzz-icu-1.8.0-dev/lib/pkgconfig/harfbuzz.pc' includedir to output /nix/store/m9df9bwjb65v7azml9swdfavcalqb9dz-harfbuzz-icu-1.8.0-dev
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/w75366ldw1ax4h024w182kx1yghgxjrh-harfbuzz-icu-1.8.0/lib
patching script interpreter paths in /nix/store/w75366ldw1ax4h024w182kx1yghgxjrh-harfbuzz-icu-1.8.0
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/m9df9bwjb65v7azml9swdfavcalqb9dz-harfbuzz-icu-1.8.0-dev/lib  /nix/store/m9df9bwjb65v7azml9swdfavcalqb9dz-harfbuzz-icu-1.8.0-dev/bin
patching script interpreter paths in /nix/store/m9df9bwjb65v7azml9swdfavcalqb9dz-harfbuzz-icu-1.8.0-dev
/nix/store/w75366ldw1ax4h024w182kx1yghgxjrh-harfbuzz-icu-1.8.0
```
