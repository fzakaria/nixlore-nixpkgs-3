From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/testing: test-driver for mypy 0.770
Date: Fri, 27 Mar 2020 08:55:32 +0000
Message-ID: <83471.r382674578@nixpkgs.nixlore.dev>
In-Reply-To: <83471@nixpkgs.nixlore.dev>
References: <83471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83471#pullrequestreview-382674578
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

```
[0 built (1 failed), 61 copied (92.5 MiB), 12.9 MiB DL]
error: build of '/nix/store/n2wkffp7frbl33lmc937642f95kmb3h7-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/83471
1 package blacklisted:
tests.nixos-functions.nixosTest-test

1 package failed to build:
python37Packages.algebraic-data-types

15 package built:
git-revise mypy nix-pin python37Packages.ics python37Packages.pyls-mypy python37Packages.pynamodb python37Packages.pytest-mypy python37Packages.tatsu python38Packages.algebraic-data-types python38Packages.mypy python38Packages.pynamodb python38Packages.pytest-mypy python38Packages.tatsu thonny zfs-replicate
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
