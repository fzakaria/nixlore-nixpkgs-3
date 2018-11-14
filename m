From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x265: 2.7 -> 2.9
Date: Wed, 14 Nov 2018 19:35:21 +0000
Message-ID: <50362.c438790141@nixpkgs.nixlore.dev>
In-Reply-To: <50362@nixpkgs.nixlore.dev>
References: <50362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50362#issuecomment-438790141
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50362&attempt_id=3f4d8668-530e-489e-a417-cd5e652bafcb)

Attempted: x265

Partial log (click to expand)
```
-- Installing: /nix/store/yxl6qslvxnniz5gpx1d66xvc8jcyraaq-x265-2.9/bin/x265
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/yxl6qslvxnniz5gpx1d66xvc8jcyraaq-x265-2.9
shrinking /nix/store/yxl6qslvxnniz5gpx1d66xvc8jcyraaq-x265-2.9/lib/libx265.so.165
shrinking /nix/store/yxl6qslvxnniz5gpx1d66xvc8jcyraaq-x265-2.9/bin/x265
strip is /nix/store/1nj4j6krp1bbmgkfxvs8108n9zl92ak6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yxl6qslvxnniz5gpx1d66xvc8jcyraaq-x265-2.9/lib  /nix/store/yxl6qslvxnniz5gpx1d66xvc8jcyraaq-x265-2.9/bin
patching script interpreter paths in /nix/store/yxl6qslvxnniz5gpx1d66xvc8jcyraaq-x265-2.9
checking for references to /build in /nix/store/yxl6qslvxnniz5gpx1d66xvc8jcyraaq-x265-2.9...
/nix/store/yxl6qslvxnniz5gpx1d66xvc8jcyraaq-x265-2.9
```
