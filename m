From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vocal: 2.2.0 -> 2.3.0
Date: Wed, 07 Nov 2018 08:43:30 +0000
Message-ID: <49772.c436547640@nixpkgs.nixlore.dev>
In-Reply-To: <49772@nixpkgs.nixlore.dev>
References: <49772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49772#issuecomment-436547640
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49772&attempt_id=3c456f41-2329-4b07-84d5-bc4cc9a17d41)

Attempted: vocal

Partial log (click to expand)
```
cannot build derivation '/nix/store/2dljjg4a97rjvmiaj4bv34g92gzya3zf-cargo-1.30.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/n0wz0d2if77aj1cy0h2wv37cnzqqj38q-librsvg-2.42.4.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/771fi75d6s69nql0528mmcvl701ci01j-gst-plugins-bad-1.14.2.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/p3n1qdyb410zbslqcnzgzggxz4bjn0yk-hook.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/cw1xyb6m4hcn87cq7wfs4hwcyzj9vp0q-icon-naming-utils-0.8.90.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5yz1pdfdznp607ba177j83idljkamj5f-adwaita-icon-theme-3.30.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/2h5xzahw9d529lc87i7j2fdgxv234gfa-geoclue-2.4.12.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/w8z9k66dk1n87i1pfnskm57wgd7yl8ab-webkitgtk-2.20.5.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/xwwrys6n4s9w31c4xbwkhr9pi2lazpf1-vocal-2.3.0.drv': 10 dependencies couldn't be built
error: build of '/nix/store/xwwrys6n4s9w31c4xbwkhr9pi2lazpf1-vocal-2.3.0.drv' failed
```
