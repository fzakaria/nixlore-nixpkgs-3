From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logcheck: 1.3.18 -> 1.3.19
Date: Wed, 06 Jun 2018 07:50:24 +0000
Message-ID: <41542.c394975138@nixpkgs.nixlore.dev>
In-Reply-To: <41542@nixpkgs.nixlore.dev>
References: <41542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41542#issuecomment-394975138
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41542&attempt_id=e4220932-e582-4ef4-b099-20ea40342599)

Attempted: logcheck

Partial log (click to expand)
```
building
build flags: SHELL=/nix/store/9gghkkqhn6v7dvpf2319qvrxkkw03vwr-bash-4.4-p19/bin/bash DESTDIR=\$\(out\) SBINDIR=sbin BINDIR=bin SHAREDIR=share/logtail/detectrotate
make: Nothing to be done for 'all'.
installing
install flags: SHELL=/nix/store/9gghkkqhn6v7dvpf2319qvrxkkw03vwr-bash-4.4-p19/bin/bash DESTDIR=\$\(out\) SBINDIR=sbin BINDIR=bin SHAREDIR=share/logtail/detectrotate install
make: 'install' is up to date.
post-installation fixup
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/yxlba7s0zjmmv7d4djaj1xj5xp1y3yp8-logcheck-1.3.19
/nix/store/yxlba7s0zjmmv7d4djaj1xj5xp1y3yp8-logcheck-1.3.19
```
