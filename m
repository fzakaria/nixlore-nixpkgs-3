From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] racket-minimal: build on darwin
Date: Wed, 21 Feb 2018 19:29:26 +0000
Message-ID: <35285.c367442421@nixpkgs.nixlore.dev>
In-Reply-To: <35285@nixpkgs.nixlore.dev>
References: <35285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35285#issuecomment-367442421
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35285&attempt_id=1eab0692-0009-4db6-bbcb-f616a089fd9d)

Partial log (click to expand)
```
shrinking /nix/store/yh3i5irfkpc6w41gjhcv4n3qr7lp6c41-racket-minimal-6.12/lib/racket/starter
shrinking /nix/store/yh3i5irfkpc6w41gjhcv4n3qr7lp6c41-racket-minimal-6.12/bin/.racket-wrapped
gzipping man pages under /nix/store/yh3i5irfkpc6w41gjhcv4n3qr7lp6c41-racket-minimal-6.12/share/man/
strip is /nix/store/skd6ix5ipkyhxzq7naylj4digawakl4j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/yh3i5irfkpc6w41gjhcv4n3qr7lp6c41-racket-minimal-6.12/lib  /nix/store/yh3i5irfkpc6w41gjhcv4n3qr7lp6c41-racket-minimal-6.12/bin
patching script interpreter paths in /nix/store/yh3i5irfkpc6w41gjhcv4n3qr7lp6c41-racket-minimal-6.12
/nix/store/yh3i5irfkpc6w41gjhcv4n3qr7lp6c41-racket-minimal-6.12/bin/.raco-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/shjmvsnwrlg7rd8m0kzgpygqq4if312z-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/yh3i5irfkpc6w41gjhcv4n3qr7lp6c41-racket-minimal-6.12...
wrong ELF type
/nix/store/yh3i5irfkpc6w41gjhcv4n3qr7lp6c41-racket-minimal-6.12
```
