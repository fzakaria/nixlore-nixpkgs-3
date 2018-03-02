From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msilbc: 2.0.3 -> 2.1.2
Date: Fri, 02 Mar 2018 03:51:33 +0000
Message-ID: <35907.c369812317@nixpkgs.nixlore.dev>
In-Reply-To: <35907@nixpkgs.nixlore.dev>
References: <35907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35907#issuecomment-369812317
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35907&attempt_id=96787c54-ee72-4db7-8e0e-4db4110e7684)

Partial log (click to expand)
```
----------------------------------------------------------------------
make[1]: Leaving directory '/build/msilbc-2.1.2'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vg88giri5l896070anfggrn622lzni26-msilbc-2.1.2
shrinking /nix/store/vg88giri5l896070anfggrn622lzni26-msilbc-2.1.2/lib/mediastreamer/plugins/libmsilbc.so.0.0.0
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/vg88giri5l896070anfggrn622lzni26-msilbc-2.1.2/lib
patching script interpreter paths in /nix/store/vg88giri5l896070anfggrn622lzni26-msilbc-2.1.2
checking for references to /build in /nix/store/vg88giri5l896070anfggrn622lzni26-msilbc-2.1.2...
/nix/store/vg88giri5l896070anfggrn622lzni26-msilbc-2.1.2
```
