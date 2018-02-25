From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imgpatchtools: init at 0.3
Date: Sun, 25 Feb 2018 16:24:23 +0000
Message-ID: <35552.c368322616@nixpkgs.nixlore.dev>
In-Reply-To: <35552@nixpkgs.nixlore.dev>
References: <35552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35552#issuecomment-368322616
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35552&attempt_id=a09e48ca-3bb7-49d2-a536-9d62b58f65ef)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/wiimw6byl5drm04bz3kdm4jv1ns8qx9n-imgpatchtools-0.3
shrinking /nix/store/wiimw6byl5drm04bz3kdm4jv1ns8qx9n-imgpatchtools-0.3/bin/imgdiff
shrinking /nix/store/wiimw6byl5drm04bz3kdm4jv1ns8qx9n-imgpatchtools-0.3/bin/BlockImageVerify
shrinking /nix/store/wiimw6byl5drm04bz3kdm4jv1ns8qx9n-imgpatchtools-0.3/bin/BlockImageUpdate
shrinking /nix/store/wiimw6byl5drm04bz3kdm4jv1ns8qx9n-imgpatchtools-0.3/bin/ApplyPatch
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/wiimw6byl5drm04bz3kdm4jv1ns8qx9n-imgpatchtools-0.3/bin
patching script interpreter paths in /nix/store/wiimw6byl5drm04bz3kdm4jv1ns8qx9n-imgpatchtools-0.3
checking for references to /build in /nix/store/wiimw6byl5drm04bz3kdm4jv1ns8qx9n-imgpatchtools-0.3...
/nix/store/wiimw6byl5drm04bz3kdm4jv1ns8qx9n-imgpatchtools-0.3
```
