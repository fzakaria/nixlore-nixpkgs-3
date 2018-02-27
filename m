From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libHX: 3.21 -> 3.22
Date: Tue, 27 Feb 2018 05:45:31 +0000
Message-ID: <35783.c368754853@nixpkgs.nixlore.dev>
In-Reply-To: <35783@nixpkgs.nixlore.dev>
References: <35783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35783#issuecomment-368754853
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35783&attempt_id=2a376bc7-e18f-495c-9a00-5fced36f9b54)

Partial log (click to expand)
```
make[1]: Leaving directory '/build/libHX-3.22'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ym7a7p70myvidwb2884s5id4x0a1nd4g-libHX-3.22
shrinking /nix/store/ym7a7p70myvidwb2884s5id4x0a1nd4g-libHX-3.22/lib/libHX_rtcheck.so
shrinking /nix/store/ym7a7p70myvidwb2884s5id4x0a1nd4g-libHX-3.22/lib/libHX.so.28.3.0
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ym7a7p70myvidwb2884s5id4x0a1nd4g-libHX-3.22/lib
patching script interpreter paths in /nix/store/ym7a7p70myvidwb2884s5id4x0a1nd4g-libHX-3.22
checking for references to /build in /nix/store/ym7a7p70myvidwb2884s5id4x0a1nd4g-libHX-3.22...
/nix/store/ym7a7p70myvidwb2884s5id4x0a1nd4g-libHX-3.22
```
