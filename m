From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krusader: 2.6.0 -> 2.7.0
Date: Thu, 17 May 2018 13:48:18 +0000
Message-ID: <40667.c389872374@nixpkgs.nixlore.dev>
In-Reply-To: <40667@nixpkgs.nixlore.dev>
References: <40667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40667#issuecomment-389872374
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40667&attempt_id=7710d8b4-00ff-4cfb-99c1-ff6fbc2ad254)

Attempted: krusader

Partial log (click to expand)
```
shrinking /nix/store/qk46il6aq1pyr1fbjfykklcpihj61cng-krusader-2.7.0/bin/.krusader-wrapped
shrinking /nix/store/qk46il6aq1pyr1fbjfykklcpihj61cng-krusader-2.7.0/lib/qt-5.10/plugins/kio_krarc.so
shrinking /nix/store/qk46il6aq1pyr1fbjfykklcpihj61cng-krusader-2.7.0/lib/qt-5.10/plugins/kio_iso.so
gzipping man pages under /nix/store/qk46il6aq1pyr1fbjfykklcpihj61cng-krusader-2.7.0/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qk46il6aq1pyr1fbjfykklcpihj61cng-krusader-2.7.0/lib  /nix/store/qk46il6aq1pyr1fbjfykklcpihj61cng-krusader-2.7.0/bin
patching script interpreter paths in /nix/store/qk46il6aq1pyr1fbjfykklcpihj61cng-krusader-2.7.0
checking for references to /build in /nix/store/qk46il6aq1pyr1fbjfykklcpihj61cng-krusader-2.7.0...
postPatchMkspecs
postPatchMkspecs
```
