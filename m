From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ncurses6: 20171125 -> 6.1
Date: Thu, 01 Feb 2018 07:28:28 +0000
Message-ID: <34477.c362181323@nixpkgs.nixlore.dev>
In-Reply-To: <34477@nixpkgs.nixlore.dev>
References: <34477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34477#issuecomment-362181323
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34477&attempt_id=none)

Partial log (click to expand)
```
cannot build derivation '/nix/store/rnj8ydi89gsbq2ds51lsmq4friwa089k-apple-framework-CoreVideo.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/ckj2q33psiwdis7ca3swl0409a8w22qc-apple-framework-Foundation.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/f3myyif18scxhar30bh44pvvxyw65gq0-apple-framework-QuartzCore.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/ij4g8s0ynfcm90rdjizabjxfi7cpa8ci-apple-framework-Carbon.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/25smldpvjl6f4p475ksjk9mc3lf78z9v-apple-framework-AudioUnit.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/pa10246wfnx9axhvy96i7i28573mabj8-apple-framework-AudioToolbox.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/jm7n8qqpm1z63xnzmbm83gf3nfz1iaz6-apple-framework-AppKit.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/3bii6795vx795kxal9y361rk5lb59jh7-apple-framework-Cocoa.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/iczy5577gja6vy6d15i2ghqh7qa80fpm-vim-8.0.1428.drv': 7 dependencies couldn't be built
error: build of '/nix/store/avj599l8n2fjbrivf6iwv78blh535ria-ncurses-6.1.drv', '/nix/store/iczy5577gja6vy6d15i2ghqh7qa80fpm-vim-8.0.1428.drv' failed
```
