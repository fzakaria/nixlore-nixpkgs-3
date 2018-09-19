From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightdm: ensure run-directory is /run/lightdm
Date: Wed, 19 Sep 2018 19:17:43 +0000
Message-ID: <46907.c422925955@nixpkgs.nixlore.dev>
In-Reply-To: <46907@nixpkgs.nixlore.dev>
References: <46907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46907#issuecomment-422925955
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46907&attempt_id=3972a7db-b9e3-4fb8-b216-3f63b9d65fbb)

Attempted: lightdm

Partial log (click to expand)
```
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/92qgqsnj2wp7spqaq7dc1zdp93rdj2zz-lightdm-1.28.0/lib  /nix/store/92qgqsnj2wp7spqaq7dc1zdp93rdj2zz-lightdm-1.28.0/libexec  /nix/store/92qgqsnj2wp7spqaq7dc1zdp93rdj2zz-lightdm-1.28.0/bin  /nix/store/92qgqsnj2wp7spqaq7dc1zdp93rdj2zz-lightdm-1.28.0/sbin
patching script interpreter paths in /nix/store/92qgqsnj2wp7spqaq7dc1zdp93rdj2zz-lightdm-1.28.0
checking for references to /build in /nix/store/92qgqsnj2wp7spqaq7dc1zdp93rdj2zz-lightdm-1.28.0...
moving /nix/store/92qgqsnj2wp7spqaq7dc1zdp93rdj2zz-lightdm-1.28.0/sbin/* to /nix/store/92qgqsnj2wp7spqaq7dc1zdp93rdj2zz-lightdm-1.28.0/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/f2mva1p16vlj3ymd7ni9qqlh002y1qzk-lightdm-1.28.0-dev
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/f2mva1p16vlj3ymd7ni9qqlh002y1qzk-lightdm-1.28.0-dev/lib
patching script interpreter paths in /nix/store/f2mva1p16vlj3ymd7ni9qqlh002y1qzk-lightdm-1.28.0-dev
checking for references to /build in /nix/store/f2mva1p16vlj3ymd7ni9qqlh002y1qzk-lightdm-1.28.0-dev...
```
