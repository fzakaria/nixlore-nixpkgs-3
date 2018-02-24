From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libcdio: 0.93 -> 2.0.0
Date: Sat, 24 Feb 2018 17:05:21 +0000
Message-ID: <35474.c368242800@nixpkgs.nixlore.dev>
In-Reply-To: <35474@nixpkgs.nixlore.dev>
References: <35474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35474#issuecomment-368242800
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35474&attempt_id=97e0de3d-183f-4117-8b2a-74be8e868df4)

Partial log (click to expand)
```
gzipping man pages under /nix/store/s6rlz1aay4kbq9ykgn9ljq4j1fbm9miy-audacious-qt5-3.9/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/s6rlz1aay4kbq9ykgn9ljq4j1fbm9miy-audacious-qt5-3.9/lib  /nix/store/s6rlz1aay4kbq9ykgn9ljq4j1fbm9miy-audacious-qt5-3.9/bin
patching script interpreter paths in /nix/store/s6rlz1aay4kbq9ykgn9ljq4j1fbm9miy-audacious-qt5-3.9
checking for references to /build in /nix/store/s6rlz1aay4kbq9ykgn9ljq4j1fbm9miy-audacious-qt5-3.9...
postPatchMkspecs
postPatchMkspecs
/nix/store/bgv6c2r2wyhc2cfr9yipzrz662qpqily-audacious-3.9
/nix/store/s6rlz1aay4kbq9ykgn9ljq4j1fbm9miy-audacious-qt5-3.9
/nix/store/zwxi5an93b13qpm3x661nayh8x959j6m-libcdio-2.0.0
```
