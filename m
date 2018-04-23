From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] cc-wrapper use xargs
Date: Mon, 23 Apr 2018 03:16:19 +0000
Message-ID: <39353.c383442970@nixpkgs.nixlore.dev>
In-Reply-To: <39353@nixpkgs.nixlore.dev>
References: <39353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39353#issuecomment-383442970
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39353&attempt_id=9548924d-9d33-4bcb-b1f4-0a6eb28c7d1c)

Attempted: diskrsync, enhanced-ctorrent

The following builds were skipped because they don't evaluate on x86_64-darwin: arb, eclib, mono, zfs

Partial log (click to expand)
```
cannot build derivation '/nix/store/xvamwg2qls37sih26xx6izbkcsc297vp-top-osx-10.11.6.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/nxgc676689n7pdhzvx9gzxw5p2p8lm00-system_cmds-osx-10.11.6.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/95hfs2h1jj96m0kgrrc4f762pgjspbrw-top.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/pg4ijgzlczrzq2837gzhrfpvcih3pynd-sysctl.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/ks41rcflpvvicf2sfh0fyqmrvg12srdw-procps-compat.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/wsz63id6265nb0xazjamcmin019b33f9-go-1.10.1.drv': 21 dependencies couldn't be built
cannot build derivation '/nix/store/7fbm5jscvmlr54bjbzwnafv68n3k2abx-parallel-20180322.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/z1cq2m68p8ima0cwyyxjfyxpwgp8q5kl-govers-20150109-3b5f175.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/ybzzi2x5w8xjic0yhbh31w9z3i18qyh3-diskrsync-unstable-2018-02-03.drv': 8 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/hmv2f82k5rd1l1j6apr86yxi3llwg927-enhanced-ctorrent.drv', '/nix/store/ybzzi2x5w8xjic0yhbh31w9z3i18qyh3-diskrsync-unstable-2018-02-03.drv' failed
```
