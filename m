From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/kubernetes: Module refactor
Date: Mon, 27 Aug 2018 11:11:41 +0000
Message-ID: <45670.c416193166@nixpkgs.nixlore.dev>
In-Reply-To: <45670@nixpkgs.nixlore.dev>
References: <45670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45670#issuecomment-416193166
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45670&attempt_id=d6d25e48-1336-456c-bb1a-9be8fc3fe7a8)

Attempted: kubernetes

Partial log (click to expand)
```
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/x21r9m4rdzp5pn17l8x144gnfi9hwc0s-kubernetes-1.11.2-man
checking for references to /build in /nix/store/x21r9m4rdzp5pn17l8x144gnfi9hwc0s-kubernetes-1.11.2-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/m9h4y077dnrfkj0axbqq4dxhcqbbds5z-kubernetes-1.11.2-pause
shrinking /nix/store/m9h4y077dnrfkj0axbqq4dxhcqbbds5z-kubernetes-1.11.2-pause/bin/pause
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/m9h4y077dnrfkj0axbqq4dxhcqbbds5z-kubernetes-1.11.2-pause/bin
patching script interpreter paths in /nix/store/m9h4y077dnrfkj0axbqq4dxhcqbbds5z-kubernetes-1.11.2-pause
checking for references to /build in /nix/store/m9h4y077dnrfkj0axbqq4dxhcqbbds5z-kubernetes-1.11.2-pause...
/nix/store/aqd31bgwzwkpwib3ib9hfympzhcj5bx7-kubernetes-1.11.2
```
