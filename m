From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiled: 1.1.6 -> 1.2.0
Date: Wed, 03 Oct 2018 09:01:49 +0000
Message-ID: <47720.c426562704@nixpkgs.nixlore.dev>
In-Reply-To: <47720@nixpkgs.nixlore.dev>
References: <47720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47720#issuecomment-426562704
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47720&attempt_id=77a13ad8-3d63-4bbf-82ef-b5932e299e13)

Attempted: tiled

Partial log (click to expand)
```
shrinking /nix/store/7zh7d65nhg5dli4l1f1s9nbflsli4pks-tiled-1.2.0/lib/tiled/plugins/libcsv.so
shrinking /nix/store/7zh7d65nhg5dli4l1f1s9nbflsli4pks-tiled-1.2.0/lib/libtiled.so.1.0.0
gzipping man pages under /nix/store/7zh7d65nhg5dli4l1f1s9nbflsli4pks-tiled-1.2.0/share/man/
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7zh7d65nhg5dli4l1f1s9nbflsli4pks-tiled-1.2.0/lib  /nix/store/7zh7d65nhg5dli4l1f1s9nbflsli4pks-tiled-1.2.0/bin
patching script interpreter paths in /nix/store/7zh7d65nhg5dli4l1f1s9nbflsli4pks-tiled-1.2.0
checking for references to /build in /nix/store/7zh7d65nhg5dli4l1f1s9nbflsli4pks-tiled-1.2.0...
postPatchMkspecs
postPatchMkspecs
/nix/store/7zh7d65nhg5dli4l1f1s9nbflsli4pks-tiled-1.2.0
```
