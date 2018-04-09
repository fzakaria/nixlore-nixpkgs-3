From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] x11idle: update version, repository
Date: Mon, 09 Apr 2018 19:22:24 +0000
Message-ID: <35676.c379864490@nixpkgs.nixlore.dev>
In-Reply-To: <35676@nixpkgs.nixlore.dev>
References: <35676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35676#issuecomment-379864490
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35676&attempt_id=f777a11e-8a3c-4f4a-8da7-f5d8d6d5838d)

Attempted: x11idle

Partial log (click to expand)
```
 * [new tag]         2.1        -> 2.1
 * [new tag]         2.2        -> 2.2
 * [new tag]         2.3        -> 2.3
 * [new tag]         2.4        -> 2.4
 * [new tag]         2.5        -> 2.5
Switched to a new branch 'fetchgit'
removing `.git'...
fixed-output derivation produced path '/nix/store/myr2dldak1vlly8svmssh7330p2kjrxp-org-mode-a23be06' with sha256 hash '0v2h56y5asrd77dcr8mq7k3yvirprx38pfmgqrql11dnzyp429pb' instead of the expected hash '1nn3zqaj43lx5xr2s1dw6ah1sdjy6mz2zsx993p4j58qnb13lvdr'
cannot build derivation '/nix/store/lr29zai9s70ckr6ami8vvpdxk4c70vr0-x11idle-unstable-2018-02-26.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/lr29zai9s70ckr6ami8vvpdxk4c70vr0-x11idle-unstable-2018-02-26.drv' failed
```
