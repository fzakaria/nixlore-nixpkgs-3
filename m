From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] nss, libpng updates
Date: Thu, 15 Nov 2018 02:21:56 +0000
Message-ID: <50374.c438892258@nixpkgs.nixlore.dev>
In-Reply-To: <50374@nixpkgs.nixlore.dev>
References: <50374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50374#issuecomment-438892258
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50374&attempt_id=3b38985c-0141-4942-b820-aa0ded3f20f5)

Attempted: libpng, nss, sqlite

Partial log (click to expand)
```
cannot build derivation '/nix/store/9lis8zrlqdni7gl2ynfxqa3xbmqiamhd-apple-framework-IOKit.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/1182d00m5j496knh6plnvyiyf7wd7n0c-apple-framework-NetFS.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/c04sn8jn200ppdqnd014mhlk76gxr9d9-apple-framework-CoreAudio.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/h1fhr2723pz03x6gdy33i86dkjfjqc8f-apple-framework-DiskArbitration.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/ggkwlays7017aqk20nb038mbpqjslbz3-apple-framework-Security.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/7wcnxab974524q2ircvjqaxd0p4hy3jl-apple-framework-ServiceManagement.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/gn8p691rp9i21d7nwp5y14pjra6y057p-apple-framework-CoreServices.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/w5p4ay6yb4v6h3i21gdbw4p42h5pan7p-nspr-4.20.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/zp6p458wikmrxxl7z5rvj6zjya43zc5r-nss-3.40.drv': 6 dependencies couldn't be built
error: build of '/nix/store/6i79kikfizw7a60sw0gjqwgraqia3c2a-sqlite-3.25.3.drv', '/nix/store/y98z2h8nq7xx8z6l9pjac80gdq3mrn5z-libpng-apng-1.6.35.drv', '/nix/store/zp6p458wikmrxxl7z5rvj6zjya43zc5r-nss-3.40.drv' failed
```
