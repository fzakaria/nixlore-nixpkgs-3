From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphviz: fix CVE-2018-10196
Date: Sun, 23 Sep 2018 18:47:08 +0000
Message-ID: <47229.c423838288@nixpkgs.nixlore.dev>
In-Reply-To: <47229@nixpkgs.nixlore.dev>
References: <47229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47229#issuecomment-423838288
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47229&attempt_id=b0fed75c-199e-4d8c-a664-b3b8ff4e1afe)

Attempted: graphviz

Partial log (click to expand)
```
building of '/nix/store/5z9al7m2dpbhhx8gai5hs5hwcqjdv2b3-mesa-noglu-18.1.8.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/90q0dfhlwm0d7zinhmbgmg5r2wa93632-libGL-1.0.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7a8a8xnvbfzbvzbsiaisnargiqgbxmyf-cairo-1.15.12.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/x6kpfbpcc7kabimrdwg8bqg7is7dj0z2-libdevil-1.7.8.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/0gybd7zp2dizp412hymzy2fwvffpm6md-absolute_gir_path.patch.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/nv3z4mmspq3h511kbs4svcb1718dbvc5-harfbuzz-1.8.8.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/rh09mzmc1sj7092kz2hfxmc36ixja0qz-gobject-introspection-1.56.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5bl22sj0b01jnr859940a6w21vp83cjw-pango-1.42.4.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/98n4d5w2hgk64jhc64jhb3naqn5vym5g-graphviz-2.40.1.drv': 2 dependencies couldn't be built
error: build of '/nix/store/98n4d5w2hgk64jhc64jhb3naqn5vym5g-graphviz-2.40.1.drv' failed
```
