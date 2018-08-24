From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udftools: 1.0.0b3 -> 2.0
Date: Fri, 24 Aug 2018 13:29:21 +0000
Message-ID: <45583.c415758970@nixpkgs.nixlore.dev>
In-Reply-To: <45583@nixpkgs.nixlore.dev>
References: <45583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45583#issuecomment-415758970
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45583&attempt_id=25e89cf3-13ee-442e-89c7-ff37bbd8c7c1)

Attempted: udftools

Partial log (click to expand)
```
shrinking /nix/store/f959l7xx7xvfsfiarhaag4fbcrivjpjz-udftools-2.0/sbin/udflabel
shrinking /nix/store/f959l7xx7xvfsfiarhaag4fbcrivjpjz-udftools-2.0/sbin/pktsetup
shrinking /nix/store/f959l7xx7xvfsfiarhaag4fbcrivjpjz-udftools-2.0/sbin/mkudffs
gzipping man pages under /nix/store/f959l7xx7xvfsfiarhaag4fbcrivjpjz-udftools-2.0/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/f959l7xx7xvfsfiarhaag4fbcrivjpjz-udftools-2.0/lib  /nix/store/f959l7xx7xvfsfiarhaag4fbcrivjpjz-udftools-2.0/bin  /nix/store/f959l7xx7xvfsfiarhaag4fbcrivjpjz-udftools-2.0/sbin
patching script interpreter paths in /nix/store/f959l7xx7xvfsfiarhaag4fbcrivjpjz-udftools-2.0
checking for references to /build in /nix/store/f959l7xx7xvfsfiarhaag4fbcrivjpjz-udftools-2.0...
moving /nix/store/f959l7xx7xvfsfiarhaag4fbcrivjpjz-udftools-2.0/sbin/* to /nix/store/f959l7xx7xvfsfiarhaag4fbcrivjpjz-udftools-2.0/bin
/nix/store/f959l7xx7xvfsfiarhaag4fbcrivjpjz-udftools-2.0
```
