From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Go cross compilation
Date: Thu, 22 Nov 2018 20:24:17 +0000
Message-ID: <50835.c441115160@nixpkgs.nixlore.dev>
In-Reply-To: <50835@nixpkgs.nixlore.dev>
References: <50835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50835#issuecomment-441115160
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50835&attempt_id=31afda8c-d649-4cc1-b9d2-00a871ab5a1f)

Attempted: pkgsCross.aarch64-multiplatform.direnv

Partial log (click to expand)
```
find: '/nix/store/z4mxmw3ysr1qyd9fzk19rm0ljd5rzwrp-govers-20150109-3b5f175': No such file or directory
find: '/nix/store/z4mxmw3ysr1qyd9fzk19rm0ljd5rzwrp-govers-20150109-3b5f175': No such file or directory
find: '/nix/store/z4mxmw3ysr1qyd9fzk19rm0ljd5rzwrp-govers-20150109-3b5f175': No such file or directory
find: '/nix/store/z4mxmw3ysr1qyd9fzk19rm0ljd5rzwrp-govers-20150109-3b5f175': No such file or directory
find: '/nix/store/z4mxmw3ysr1qyd9fzk19rm0ljd5rzwrp-govers-20150109-3b5f175': No such file or directory
find: '/nix/store/z4mxmw3ysr1qyd9fzk19rm0ljd5rzwrp-govers-20150109-3b5f175': No such file or directory
find: '/nix/store/z4mxmw3ysr1qyd9fzk19rm0ljd5rzwrp-govers-20150109-3b5f175': No such file or directory
strip is /nix/store/4wic98ibvzb79nfrlq4gjpnys6d1ywl6-cctools-binutils-darwin/bin/strip
cannot build derivation '/nix/store/dm8awlgwi01ic1ldm63scj0vdhqs7l0q-direnv-2.17.0.drv': 3 dependencies couldn't be built
error: build of '/nix/store/dm8awlgwi01ic1ldm63scj0vdhqs7l0q-direnv-2.17.0.drv' failed
```
