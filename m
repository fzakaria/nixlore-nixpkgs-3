From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] giac: re-add lapack without atlas
Date: Sun, 13 May 2018 22:49:00 +0000
Message-ID: <40458.c388661712@nixpkgs.nixlore.dev>
In-Reply-To: <40458@nixpkgs.nixlore.dev>
References: <40458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40458#issuecomment-388661712
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40458&attempt_id=06f1c34a-a86d-4bac-a2dc-77f6c985ade7)

Attempted: giac

Partial log (click to expand)
```
shrinking /nix/store/98r5a59bip3f94yhfb04z4gw1v9dj788-giac-1.4.9-59/lib/libgiac.so.0.0.0
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/98r5a59bip3f94yhfb04z4gw1v9dj788-giac-1.4.9-59/lib  /nix/store/98r5a59bip3f94yhfb04z4gw1v9dj788-giac-1.4.9-59/bin
patching script interpreter paths in /nix/store/98r5a59bip3f94yhfb04z4gw1v9dj788-giac-1.4.9-59
/nix/store/98r5a59bip3f94yhfb04z4gw1v9dj788-giac-1.4.9-59/bin/pgiac: interpreter directive changed from "/usr/bin/perl" to "/nix/store/cxdmh98g0lvl1dyq304c1lq7f90dh01f-perl-5.24.3/bin/perl"
checking for references to /build in /nix/store/98r5a59bip3f94yhfb04z4gw1v9dj788-giac-1.4.9-59...
shrinking RPATHs of ELF executables and libraries in /nix/store/7m00wxwnpydh6v0jsz2sxn8x4k6y8jn8-giac-1.4.9-59-doc
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/7m00wxwnpydh6v0jsz2sxn8x4k6y8jn8-giac-1.4.9-59-doc
checking for references to /build in /nix/store/7m00wxwnpydh6v0jsz2sxn8x4k6y8jn8-giac-1.4.9-59-doc...
```
