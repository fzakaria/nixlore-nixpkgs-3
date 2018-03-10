From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wcslib: 5.15 -> 5.18
Date: Sat, 10 Mar 2018 01:35:34 +0000
Message-ID: <36716.c371991421@nixpkgs.nixlore.dev>
In-Reply-To: <36716@nixpkgs.nixlore.dev>
References: <36716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36716#issuecomment-371991421
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36716&attempt_id=da8cd37f-4db0-4896-b1a8-b566d9940b9f)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/16x7f84303ggbz254y5xm13cagb9hhxs-wcslib-5.18
shrinking /nix/store/16x7f84303ggbz254y5xm13cagb9hhxs-wcslib-5.18/bin/fitshdr
shrinking /nix/store/16x7f84303ggbz254y5xm13cagb9hhxs-wcslib-5.18/lib/libwcs.so.5.18
gzipping man pages under /nix/store/16x7f84303ggbz254y5xm13cagb9hhxs-wcslib-5.18/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/16x7f84303ggbz254y5xm13cagb9hhxs-wcslib-5.18/lib  /nix/store/16x7f84303ggbz254y5xm13cagb9hhxs-wcslib-5.18/bin
patching script interpreter paths in /nix/store/16x7f84303ggbz254y5xm13cagb9hhxs-wcslib-5.18
checking for references to /build in /nix/store/16x7f84303ggbz254y5xm13cagb9hhxs-wcslib-5.18...
/nix/store/16x7f84303ggbz254y5xm13cagb9hhxs-wcslib-5.18
```
