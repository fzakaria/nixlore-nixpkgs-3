From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texinfo: fix for the new perl
Date: Wed, 05 Sep 2018 01:05:36 +0000
Message-ID: <46075.c418565648@nixpkgs.nixlore.dev>
In-Reply-To: <46075@nixpkgs.nixlore.dev>
References: <46075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46075#issuecomment-418565648
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46075&attempt_id=66bbb1b7-c715-4850-8c5b-b75b76fe7988)

Attempted: texinfo

Partial log (click to expand)
```
cannot build derivation '/nix/store/zlfqhvv06my0xpn3wxwmd7f9vxhg202n-diffutils-3.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/4qx3kzdff6r38lkvrm7a3ns14cf9rnyf-findutils-4.6.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/xj0dwg3mwg5np6s87lvdlg903v029pi7-libtool-2.4.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/609q7nc4hyc9vrd8ax17xabplq0z45ra-gcc-wrapper-7.3.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/dilyz9aswf0pa293hwd8bmqngjc4c4v4-hook.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/5m5qmd7987ksgnm06iq9asxb40p08499-patch-2.7.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/ajfcjr7ciiw53zbwy56bphv42ci42c4a-stdenv-linux.drv': 25 dependencies couldn't be built
cannot build derivation '/nix/store/xdh6pvq95dldk6wy64l2593rhs45kc3w-perl-5.28.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/8dhb3alamarg0dbarka9n9m3i538192n-texinfo-6.5.drv': 5 dependencies couldn't be built
error: build of '/nix/store/8dhb3alamarg0dbarka9n9m3i538192n-texinfo-6.5.drv' failed
```
