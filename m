From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] patch-shebangs: respect cross compilation for 18.09
Date: Wed, 05 Sep 2018 20:54:21 +0000
Message-ID: <46108.c418878011@nixpkgs.nixlore.dev>
In-Reply-To: <46108@nixpkgs.nixlore.dev>
References: <46108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46108#issuecomment-418878011
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46108&attempt_id=71890dc7-8dd8-45a0-ac95-8858ba0ae0e6)

Attempted: dhcpcd, stdenv

Partial log (click to expand)
```
cannot build derivation '/nix/store/5kb2175p39bi3j41cl16kxv0nnw62izz-meson-0.46.1.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/kzxsm8b0908952w9g7n4wg25h203qvk8-python3.6-lxml-4.2.4.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/f6zwwvpvinm4zq512g987gs3wc7l5b0d-gnome-doc-utils-0.20.10.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/fh8jsrambn0aq06rvigyz87vb6kghsqg-python3-3.6.6-env.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/g8mi9wp6sn9lnczqb6qx3sqbjgm625z5-shadow-4.6.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/lpx53k26nfx9h1jc9bcyh3hjzv1j0l9k-util-linux-2.32.1.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/ypx34axxbd3xqv9j936l3flb0p8zy716-glib-2.56.0.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/ajn3f20hd6nmkf6vbbxhx475bwwm14sk-systemd-239.drv': 42 dependencies couldn't be built
cannot build derivation '/nix/store/qkj11c06is3p2a1w0kdny4clk7q5aqk5-dhcpcd-7.0.8.drv': 4 dependencies couldn't be built
error: build of '/nix/store/kvz4sdp8s9xd4bcy1wkv4xqx3lqfnkas-stdenv-linux.drv', '/nix/store/qkj11c06is3p2a1w0kdny4clk7q5aqk5-dhcpcd-7.0.8.drv' failed
```
