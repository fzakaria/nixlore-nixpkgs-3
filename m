From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fribidi: 1.0.4 -> 1.0.5
Date: Thu, 09 Aug 2018 00:28:28 +0000
Message-ID: <44782.c411597565@nixpkgs.nixlore.dev>
In-Reply-To: <44782@nixpkgs.nixlore.dev>
References: <44782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44782#issuecomment-411597565
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44782&attempt_id=e1f11be3-0ee5-4968-b027-966a8c4fe4ba)

Attempted: fribidi

Partial log (click to expand)
```
Removing empty /nix/store/war331zzmgrzwisnmr2kgr5j988m96cf-fribidi-1.0.5/share/man/ and (possibly) its parents
Patching '/nix/store/war331zzmgrzwisnmr2kgr5j988m96cf-fribidi-1.0.5/lib/pkgconfig/fribidi.pc' includedir to output /nix/store/war331zzmgrzwisnmr2kgr5j988m96cf-fribidi-1.0.5
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/war331zzmgrzwisnmr2kgr5j988m96cf-fribidi-1.0.5/lib  /nix/store/war331zzmgrzwisnmr2kgr5j988m96cf-fribidi-1.0.5/bin
patching script interpreter paths in /nix/store/war331zzmgrzwisnmr2kgr5j988m96cf-fribidi-1.0.5
/nix/store/war331zzmgrzwisnmr2kgr5j988m96cf-fribidi-1.0.5/lib/libfribidi.0.dylib: fixing dylib
gzipping man pages under /nix/store/92b26jn5zlnsv2isfvn2s1v5vn9gwqhx-fribidi-1.0.5-devdoc/share/man/
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/92b26jn5zlnsv2isfvn2s1v5vn9gwqhx-fribidi-1.0.5-devdoc
/nix/store/war331zzmgrzwisnmr2kgr5j988m96cf-fribidi-1.0.5
```
