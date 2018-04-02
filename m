From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine: 3.4 -> 3.5
Date: Mon, 02 Apr 2018 02:25:49 +0000
Message-ID: <38308.c377839085@nixpkgs.nixlore.dev>
In-Reply-To: <38308@nixpkgs.nixlore.dev>
References: <38308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38308#issuecomment-377839085
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38308&attempt_id=a927dd2a-e350-451c-a5f6-c027bd28fbdd)

Attempted: wine, wineStaging

Partial log (click to expand)
```
test [codegen] codegen/vec-optimizes-away.rs ... ok
test [codegen] codegen/remap_path_prefix/main.rs ... ok
test [codegen] codegen/x86_mmx.rs ... ok
test [codegen] codegen/zip.rs ... ok
building of '/nix/store/9pg262axywa6jlv10731vlldc4hzyy8p-rustc-1.24.0.drv' timed out after 4000 seconds
cannot build derivation '/nix/store/acq1qgbgxsz5pnlfscj9bmh63qcwygn4-cargo-0.24.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/1l0kfja1xgaj0jv3d3h4xb2ic51ykkyi-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/70wi37pvp4r16snpv59cyz31jjyixpgl-gst-plugins-bad-1.12.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jmzg674ksbcdibyb4rhn6p0jnsazn3qx-wine-3.5-staging.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/jmzg674ksbcdibyb4rhn6p0jnsazn3qx-wine-3.5-staging.drv' failed
```
