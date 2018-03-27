From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Backport: opal: build with gcc6
Date: Tue, 27 Mar 2018 22:07:28 +0000
Message-ID: <37942.c376691787@nixpkgs.nixlore.dev>
In-Reply-To: <37942@nixpkgs.nixlore.dev>
References: <37942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37942#issuecomment-376691787
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37942&attempt_id=38bbce78-f8c7-4946-9467-cd9003f658c8)

Attempted: opal

Partial log (click to expand)
```
shrinking /nix/store/p0nq24pydvh5ys2arn9g0mzphv7j5gzk-opal-3.10.10/lib/opal-3.10.10/codecs/audio/speex_ptplugin.so
shrinking /nix/store/p0nq24pydvh5ys2arn9g0mzphv7j5gzk-opal-3.10.10/lib/opal-3.10.10/codecs/audio/iLBC_ptplugin.so
shrinking /nix/store/p0nq24pydvh5ys2arn9g0mzphv7j5gzk-opal-3.10.10/lib/opal-3.10.10/codecs/audio/gsmamrcodec_ptplugin.so
shrinking /nix/store/p0nq24pydvh5ys2arn9g0mzphv7j5gzk-opal-3.10.10/lib/opal-3.10.10/codecs/audio/gsm0610_ptplugin.so
shrinking /nix/store/p0nq24pydvh5ys2arn9g0mzphv7j5gzk-opal-3.10.10/lib/libopal.so.3.10.10
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/p0nq24pydvh5ys2arn9g0mzphv7j5gzk-opal-3.10.10/lib
patching script interpreter paths in /nix/store/p0nq24pydvh5ys2arn9g0mzphv7j5gzk-opal-3.10.10
checking for references to /build in /nix/store/p0nq24pydvh5ys2arn9g0mzphv7j5gzk-opal-3.10.10...
/nix/store/p0nq24pydvh5ys2arn9g0mzphv7j5gzk-opal-3.10.10
```
