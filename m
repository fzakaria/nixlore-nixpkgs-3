From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udftools: 1.0.0b3 -> 2.0
Date: Mon, 27 Aug 2018 06:45:34 +0000
Message-ID: <45583.c416130658@nixpkgs.nixlore.dev>
In-Reply-To: <45583@nixpkgs.nixlore.dev>
References: <45583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45583#issuecomment-416130658
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45583&attempt_id=9e4d785e-1ccb-490e-81d6-0c0c39f1ac42)

Attempted: udftools

Partial log (click to expand)
```
shrinking /nix/store/z06v0mqg92xf8y0wh6srxy1f32k49dnf-udftools-2.0/sbin/udflabel
shrinking /nix/store/z06v0mqg92xf8y0wh6srxy1f32k49dnf-udftools-2.0/sbin/pktsetup
shrinking /nix/store/z06v0mqg92xf8y0wh6srxy1f32k49dnf-udftools-2.0/sbin/mkudffs
gzipping man pages under /nix/store/z06v0mqg92xf8y0wh6srxy1f32k49dnf-udftools-2.0/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z06v0mqg92xf8y0wh6srxy1f32k49dnf-udftools-2.0/lib  /nix/store/z06v0mqg92xf8y0wh6srxy1f32k49dnf-udftools-2.0/bin  /nix/store/z06v0mqg92xf8y0wh6srxy1f32k49dnf-udftools-2.0/sbin
patching script interpreter paths in /nix/store/z06v0mqg92xf8y0wh6srxy1f32k49dnf-udftools-2.0
checking for references to /build in /nix/store/z06v0mqg92xf8y0wh6srxy1f32k49dnf-udftools-2.0...
moving /nix/store/z06v0mqg92xf8y0wh6srxy1f32k49dnf-udftools-2.0/sbin/* to /nix/store/z06v0mqg92xf8y0wh6srxy1f32k49dnf-udftools-2.0/bin
/nix/store/z06v0mqg92xf8y0wh6srxy1f32k49dnf-udftools-2.0
```
