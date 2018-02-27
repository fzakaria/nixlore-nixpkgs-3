From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libva: 2.0.0 -> 2.1.0
Date: Tue, 27 Feb 2018 06:13:51 +0000
Message-ID: <35812.c368759284@nixpkgs.nixlore.dev>
In-Reply-To: <35812@nixpkgs.nixlore.dev>
References: <35812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35812#issuecomment-368759284
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35812&attempt_id=7789a72c-5538-41b7-bc47-e88b5125d62c)

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/lj7b1516h1iabdk98dlgbjsdjnp73jy3-libva-2.1.0-dev
checking for references to /build in /nix/store/lj7b1516h1iabdk98dlgbjsdjnp73jy3-libva-2.1.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/j9q4hfxhmmhm01y8jaicl85cc86ifmv9-libva-2.1.0
shrinking /nix/store/j9q4hfxhmmhm01y8jaicl85cc86ifmv9-libva-2.1.0/lib/libva-drm.so.2.100.0
shrinking /nix/store/j9q4hfxhmmhm01y8jaicl85cc86ifmv9-libva-2.1.0/lib/libva.so.2.100.0
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/j9q4hfxhmmhm01y8jaicl85cc86ifmv9-libva-2.1.0/lib
patching script interpreter paths in /nix/store/j9q4hfxhmmhm01y8jaicl85cc86ifmv9-libva-2.1.0
checking for references to /build in /nix/store/j9q4hfxhmmhm01y8jaicl85cc86ifmv9-libva-2.1.0...
/nix/store/lj7b1516h1iabdk98dlgbjsdjnp73jy3-libva-2.1.0-dev
```
