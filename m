From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma5: 5.13.2 -> 5.13.4
Date: Thu, 09 Aug 2018 22:34:34 +0000
Message-ID: <44643.c411919512@nixpkgs.nixlore.dev>
In-Reply-To: <44643@nixpkgs.nixlore.dev>
References: <44643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44643#issuecomment-411919512
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44643&attempt_id=ce3579e5-b0dc-409f-946a-05dfb4d65a72)

Attempted: plasma-desktop, sddm-kcm

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/i5s757q3gsccn3m3vxjz10g5nwvzjvcg-network-manager-1.12.2-dev
checking for references to /build in /nix/store/i5s757q3gsccn3m3vxjz10g5nwvzjvcg-network-manager-1.12.2-dev...
cannot build derivation '/nix/store/181xpcb4cavzbi5dg9cyxzlyvywbzn53-kdelibs4support-5.48.0.drv': 31 dependencies couldn't be built
cannot build derivation '/nix/store/ilsf73pzdr3xkyvk6lsy55hc3cpy3cq1-networkmanager-qt-5.48.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/i6qkgyj902zvm6n1lxpfwgjnqla5v97j-kscreenlocker-5.13.4.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/qncnfkc4izafb05s8i07mmn74syidbb5-ksysguard-5.13.4.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/fay2zimz00bn6xcnyyfv9jdqv3p1208i-kwin-5.13.4.drv': 32 dependencies couldn't be built
cannot build derivation '/nix/store/jh68x98xg8c8pip67fdw2x484vz6i9j1-plasma-workspace-5.13.4.drv': 42 dependencies couldn't be built
cannot build derivation '/nix/store/8a7wf6b6sw6sbv79qfn8x9z72g65v3yv-plasma-desktop-5.13.4.drv': 32 dependencies couldn't be built
error: build of '/nix/store/8a7wf6b6sw6sbv79qfn8x9z72g65v3yv-plasma-desktop-5.13.4.drv', '/nix/store/fnwr92fwbzydakvh5j57qw1g2l44l35p-sddm-kcm-5.13.4.drv' failed
```
