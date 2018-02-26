From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dico: 2.4 -> 2.5
Date: Mon, 26 Feb 2018 05:39:48 +0000
Message-ID: <35620.c368395680@nixpkgs.nixlore.dev>
In-Reply-To: <35620@nixpkgs.nixlore.dev>
References: <35620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35620#issuecomment-368395680
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35620&attempt_id=e32695d3-76f1-438e-94c3-e5446fb45b49)

Partial log (click to expand)
```
shrinking /nix/store/5llf40qyakay8zf31qlsp3yil7dhh1gg-dico-2.5/lib/dico/gcide.so
shrinking /nix/store/5llf40qyakay8zf31qlsp3yil7dhh1gg-dico-2.5/lib/dico/dictorg.so
shrinking /nix/store/5llf40qyakay8zf31qlsp3yil7dhh1gg-dico-2.5/lib/dico/echo.so
shrinking /nix/store/5llf40qyakay8zf31qlsp3yil7dhh1gg-dico-2.5/lib/libdico.so.1.0.0
gzipping man pages under /nix/store/5llf40qyakay8zf31qlsp3yil7dhh1gg-dico-2.5/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5llf40qyakay8zf31qlsp3yil7dhh1gg-dico-2.5/lib  /nix/store/5llf40qyakay8zf31qlsp3yil7dhh1gg-dico-2.5/libexec  /nix/store/5llf40qyakay8zf31qlsp3yil7dhh1gg-dico-2.5/bin
patching script interpreter paths in /nix/store/5llf40qyakay8zf31qlsp3yil7dhh1gg-dico-2.5
checking for references to /build in /nix/store/5llf40qyakay8zf31qlsp3yil7dhh1gg-dico-2.5...
/nix/store/5llf40qyakay8zf31qlsp3yil7dhh1gg-dico-2.5
```
