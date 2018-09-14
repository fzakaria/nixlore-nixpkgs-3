From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heptio-ark: 0.9.0 -> 0.9.4
Date: Fri, 14 Sep 2018 23:59:13 +0000
Message-ID: <46662.c421513284@nixpkgs.nixlore.dev>
In-Reply-To: <46662@nixpkgs.nixlore.dev>
References: <46662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46662#issuecomment-421513284
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46662&attempt_id=ede5d655-d2c7-4ca2-ad27-2dc09b20afc1)

Attempted: heptio-ark

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/530lp55wnqax51grfcp9r50d20c01k5h-heptio-ark-0.9.4-bin
shrinking /nix/store/530lp55wnqax51grfcp9r50d20c01k5h-heptio-ark-0.9.4-bin/bin/ark-restic-restore-helper
cannot find section .dynamic
shrinking /nix/store/530lp55wnqax51grfcp9r50d20c01k5h-heptio-ark-0.9.4-bin/bin/ark
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/530lp55wnqax51grfcp9r50d20c01k5h-heptio-ark-0.9.4-bin/bin
patching script interpreter paths in /nix/store/530lp55wnqax51grfcp9r50d20c01k5h-heptio-ark-0.9.4-bin
checking for references to /build in /nix/store/530lp55wnqax51grfcp9r50d20c01k5h-heptio-ark-0.9.4-bin...
cannot find section .dynamic
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
```
