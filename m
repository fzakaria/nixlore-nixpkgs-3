From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] nss, libpng updates
Date: Thu, 15 Nov 2018 03:22:14 +0000
Message-ID: <50374.c438903163@nixpkgs.nixlore.dev>
In-Reply-To: <50374@nixpkgs.nixlore.dev>
References: <50374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50374#issuecomment-438903163
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50374&attempt_id=338739cd-7c00-49f2-9134-2ee18cf98bc4)

Attempted: libpng, nss

Partial log (click to expand)
```
cannot build derivation '/nix/store/k448i7ghardzd4mbc04jsmjmh40hqgkw-apple-framework-IOKit.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/2dbrihg7a9q8ba9fr7npykinw1b8vahj-apple-framework-NetFS.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/jllgqm4lfk2xwwgbiv3m8ifsvh1afnqi-apple-framework-CoreAudio.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/xc9mcg9621lafjblygbajyn4v1hxrkc8-apple-framework-DiskArbitration.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/0kxl4fs1ln3bdvv3j1cvn0ph9swibg7d-apple-framework-Security.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/1im44y1mkxifk7zdb81z1s01k6vwgwsn-apple-framework-ServiceManagement.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/dxv6ha4sf9yv71y4xshs8i5mk3gikc31-apple-framework-CoreServices.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/xb9cm33z1fphdkx99clm18ybhk8f3q38-nspr-4.20.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/4rwlg5d8gjmd7418mp861x6dzsfwyibh-nss-3.40.drv': 6 dependencies couldn't be built
error: build of '/nix/store/4rwlg5d8gjmd7418mp861x6dzsfwyibh-nss-3.40.drv', '/nix/store/y98z2h8nq7xx8z6l9pjac80gdq3mrn5z-libpng-apng-1.6.35.drv' failed
```
