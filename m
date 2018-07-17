From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: 9.12.1-P2 -> 9.12.2
Date: Tue, 17 Jul 2018 02:25:08 +0000
Message-ID: <43648.c405438964@nixpkgs.nixlore.dev>
In-Reply-To: <43648@nixpkgs.nixlore.dev>
References: <43648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43648#issuecomment-405438964
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43648&attempt_id=2c23d690-9355-448b-b3ad-aafd837840a8)

Attempted: bind, dnsutils

Partial log (click to expand)
```
strip is /nix/store/qvj6bdvy7vdaxi3my0nq8ghf14njh8wk-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/x8qfn0h250j7h1xscm4670gg26c1fdd5-bind-9.12.2-man
strip is /nix/store/qvj6bdvy7vdaxi3my0nq8ghf14njh8wk-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/hw8lpd8pfnzz13g2ypvi2cqhrjv1bv2s-bind-9.12.2-dnsutils/bin
patching script interpreter paths in /nix/store/hw8lpd8pfnzz13g2ypvi2cqhrjv1bv2s-bind-9.12.2-dnsutils
strip is /nix/store/qvj6bdvy7vdaxi3my0nq8ghf14njh8wk-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/bki7ck3fm7dpgf5lhpnvcb9xgrqn915b-bind-9.12.2-host/bin
patching script interpreter paths in /nix/store/bki7ck3fm7dpgf5lhpnvcb9xgrqn915b-bind-9.12.2-host
/nix/store/4ijmmfchwgw83xjrv8qbnqx32m0g7afk-bind-9.12.2
/nix/store/hw8lpd8pfnzz13g2ypvi2cqhrjv1bv2s-bind-9.12.2-dnsutils
```
