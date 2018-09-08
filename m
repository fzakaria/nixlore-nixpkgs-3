From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: Adds patch for missing synctex header. (Fixes zathura build)
Date: Sat, 08 Sep 2018 21:02:00 +0000
Message-ID: <46376.c419672572@nixpkgs.nixlore.dev>
In-Reply-To: <46376@nixpkgs.nixlore.dev>
References: <46376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46376#issuecomment-419672572
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46376&attempt_id=0c59e44e-5e43-45e7-8aae-2d74899fdc1d)

Attempted: texlive.bin.core

Partial log (click to expand)
```
cannot build derivation '/nix/store/b05rb88drkc3nycjlwzrpbnhjnsabh9z-xmlto-0.0.28.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/fbd0pr17fw2vh08fs7xxhhf6cbxafm1k-giflib-5.1.4.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/4vkp2w5d31c10xr1ymdnjdaak2v966yp-openjpeg-2.3.0.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/z96nfd4h2g0wrpasg0bwnd2wqa8k4ndr-poppler-data-0.4.9.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/3xrjp3j702f5b83npxj2msr97lc2k42x-zziplib-0.13.69.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/q7y2ba9xrxb078iby0c2pjmzd6vp3acv-libwebp-1.0.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/yr1jf6wsfzlnllfqigb09rc2imj54mhb-poppler-min-0.67.0.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/c14rmlaz1mz05yw7jvxnzxqm4kkh4gjq-gd-2.2.5.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/ncsfvhiin1b1vfsmw1a4y0m6gs8klisc-texlive-bin-2018.drv': 13 dependencies couldn't be built
error: build of '/nix/store/ncsfvhiin1b1vfsmw1a4y0m6gs8klisc-texlive-bin-2018.drv' failed
```
