From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] trivial: random fixes
Date: Sat, 17 Nov 2018 10:22:51 +0000
Message-ID: <50491.c439606206@nixpkgs.nixlore.dev>
In-Reply-To: <50491@nixpkgs.nixlore.dev>
References: <50491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50491#issuecomment-439606206
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50491&attempt_id=8a189fca-b3b1-4ea5-91a7-a7063131e88e)

Attempted: vlc

Partial log (click to expand)
```
copying path '/nix/store/k6iaw5lx45381dd1jk3x1q5cm81f93ln-qtbase-5.11.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/3l8mcnva588ny66r853p2pnxbyavrjpa-qtsvg-5.11.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/nv4ra6w47kmf2b7f1fx4xdby740k8lkj-qtx11extras-5.11.1' from 'https://cache.nixos.org'...
copying path '/nix/store/k0b7d613pzi81y719mn11yvhpd0zqhrb-samba-4.7.10-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/413vv31wz8l4iakz3nxjzr3iwkcrlkpk-ffmpeg-3.4.4-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/za2hvx6gsv0pjncdw7mbdfvyziqxlplz-ffmpeg-3.4.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/hi47cy285qx4cbcm9sr0zvkpv6dc5c8h-qtsvg-5.11.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/cavbzcrrp75iipd46hihzs99m4yryr0l-qtx11extras-5.11.1-dev' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/pxah67q462hgji2123dprc1h8y5qkmmy-vlc-3.0.4.drv': 1 dependencies couldn't be built
error: build of '/nix/store/pxah67q462hgji2123dprc1h8y5qkmmy-vlc-3.0.4.drv' failed
```
