From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound: 1.7.1 -> 1.7.2
Date: Wed, 13 Jun 2018 16:20:39 +0000
Message-ID: <41933.c396999097@nixpkgs.nixlore.dev>
In-Reply-To: <41933@nixpkgs.nixlore.dev>
References: <41933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41933#issuecomment-396999097
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41933&attempt_id=ad515856-8dd1-44d6-925c-2e59501514ba)

Attempted: unbound

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/spd39ag9l1y86fcp1fvz916bkhhs3dvf-unbound-1.7.2/lib  /nix/store/spd39ag9l1y86fcp1fvz916bkhhs3dvf-unbound-1.7.2/bin
patching script interpreter paths in /nix/store/spd39ag9l1y86fcp1fvz916bkhhs3dvf-unbound-1.7.2
/nix/store/spd39ag9l1y86fcp1fvz916bkhhs3dvf-unbound-1.7.2/bin/unbound-control-setup: interpreter directive changed from "/bin/sh" to "/nix/store/9gghkkqhn6v7dvpf2319qvrxkkw03vwr-bash-4.4-p19/bin/sh"
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/vpgzq7xqx34yh5syhgrz4d5lspp2w3ir-unbound-1.7.2-lib/lib
patching script interpreter paths in /nix/store/vpgzq7xqx34yh5syhgrz4d5lspp2w3ir-unbound-1.7.2-lib
gzipping man pages under /nix/store/lnrf6ki21pf4mjg93xy7cbwf35yyc7l9-unbound-1.7.2-man/share/man/
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/lnrf6ki21pf4mjg93xy7cbwf35yyc7l9-unbound-1.7.2-man
/nix/store/spd39ag9l1y86fcp1fvz916bkhhs3dvf-unbound-1.7.2
```
