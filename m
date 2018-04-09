From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] x11idle: update version, repository
Date: Mon, 09 Apr 2018 19:20:38 +0000
Message-ID: <35676.c379864049@nixpkgs.nixlore.dev>
In-Reply-To: <35676@nixpkgs.nixlore.dev>
References: <35676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35676#issuecomment-379864049
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35676&attempt_id=c4d6bd6c-18c6-407e-a61e-7e779d32ff93)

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
output path ‘/nix/store/3l6n0wp6k2vigh2lnqqnvyfdmldfgfbh-org-mode-a23be06’ has r:sha256 hash ‘0v2h56y5asrd77dcr8mq7k3yvirprx38pfmgqrql11dnzyp429pb’ when ‘1nn3zqaj43lx5xr2s1dw6ah1sdjy6mz2zsx993p4j58qnb13lvdr’ was expected
cannot build derivation ‘/nix/store/1f892gjpdvfrssm5cry4a60rzbl6j1qf-x11idle-unstable-2018-02-26.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/1f892gjpdvfrssm5cry4a60rzbl6j1qf-x11idle-unstable-2018-02-26.drv’ failed
```
