From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.browser-cookie3: init at 0.6.4
Date: Mon, 06 Aug 2018 20:47:36 +0000
Message-ID: <44562.c410847972@nixpkgs.nixlore.dev>
In-Reply-To: <44562@nixpkgs.nixlore.dev>
References: <44562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44562#issuecomment-410847972
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44562&attempt_id=a493be1d-7f92-4d8e-96f5-44ea2509bb87)

Attempted: python3.pkgs.browser-cookie3

Partial log (click to expand)
```
cannot build derivation '/nix/store/710vqvygw8six7aw8sbla2ap2c44mxbx-cairo-1.15.12.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/q6hp7sdpp2fikzmjl0h2rr3lqglzniir-absolute_gir_path.patch.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/9yll33z86ap21msw6xa9b3fwnwzwvikl-python3.6-pycairo-1.16.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/gxl5kw896mbsh4dydi1r2bkyv871g24i-gobject-introspection-1.56.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5qrjlzm53pc2s37j0q3vj0igbyxhcbib-python3.6-pygobject-3.26.1.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/7592hngwlj95qhyp0d4jpikqs5zijrsi-python3.6-dbus-python-1.2.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/fj71hyp3ca1x4zj4p3kwzx80xzlf5vfp-python3.6-secretstorage-2.3.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/6yjy3i6vx0ymqy3bfry541vgpqwf6pi9-python3.6-keyring-13.2.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/c3lh3406j3wngv5iwpfysc1w2gndasxc-python3.6-browser-cookie3-0.6.4.drv': 1 dependencies couldn't be built
error: build of '/nix/store/c3lh3406j3wngv5iwpfysc1w2gndasxc-python3.6-browser-cookie3-0.6.4.drv' failed
```
