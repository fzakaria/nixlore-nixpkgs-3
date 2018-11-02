From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] granite: 5.1.0 -> 5.2.0
Date: Fri, 02 Nov 2018 20:01:51 +0000
Message-ID: <49648.c435492575@nixpkgs.nixlore.dev>
In-Reply-To: <49648@nixpkgs.nixlore.dev>
References: <49648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49648#issuecomment-435492575
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49648&attempt_id=c75c2438-5345-4932-8974-acb286dccb57)

Attempted: deepin.deepin-wm

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8pgnwb62893vfg96cmypkrmrnd9rq49j-deepin-wm-1.9.32
shrinking /nix/store/8pgnwb62893vfg96cmypkrmrnd9rq49j-deepin-wm-1.9.32/bin/deepin-wm
shrinking /nix/store/8pgnwb62893vfg96cmypkrmrnd9rq49j-deepin-wm-1.9.32/lib/deepin-wm/plugins/libgala-zoom.so
shrinking /nix/store/8pgnwb62893vfg96cmypkrmrnd9rq49j-deepin-wm-1.9.32/lib/libdeepin-wm.so.0.0.0
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8pgnwb62893vfg96cmypkrmrnd9rq49j-deepin-wm-1.9.32/lib  /nix/store/8pgnwb62893vfg96cmypkrmrnd9rq49j-deepin-wm-1.9.32/bin
patching script interpreter paths in /nix/store/8pgnwb62893vfg96cmypkrmrnd9rq49j-deepin-wm-1.9.32
checking for references to /build in /nix/store/8pgnwb62893vfg96cmypkrmrnd9rq49j-deepin-wm-1.9.32...
/nix/store/8pgnwb62893vfg96cmypkrmrnd9rq49j-deepin-wm-1.9.32
```
