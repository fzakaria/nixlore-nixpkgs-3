From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xf86_input_wacom: 0.35.0 -> 0.36.0
Date: Wed, 21 Mar 2018 23:39:10 +0000
Message-ID: <37567.c375130964@nixpkgs.nixlore.dev>
In-Reply-To: <37567@nixpkgs.nixlore.dev>
References: <37567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37567#issuecomment-375130964
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37567&attempt_id=256a3865-4a82-4cf1-8444-785a2ff71e15)

Attempted: xf86_input_wacom

Partial log (click to expand)
```
cannot build derivation '/nix/store/vkax8jcq5j0cxpry9gfrjirrzkyy2kfs-dbus-1.10.24.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/55q0hd7iis8rcdny26jx8bvwk94ds8z9-libXmu-1.1.2.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/3m7w7wkcb7h0cqawaqfl23n51k7mmnr2-libXpm-3.5.12.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/w0nvvwksl6phcf0x2g3g72xf2kjw9hgw-libXaw-1.0.13.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/rpnz45in5lkdjp5r2glvllx9b0b203ip-llvm-5.0.1.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/lrqnnjzy4f73apgc37zdv0lixyvwia4h-mesa-noglu-17.3.6.drv': 33 dependencies couldn't be built
cannot build derivation '/nix/store/fhvxi8qd64n57dz3l1livzs6vy4m12xg-epoxy-1.5.0.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/f4916ylsd1kymj6kkf347j8g9li089f9-xorg-server-1.19.6.drv': 59 dependencies couldn't be built
cannot build derivation '/nix/store/2hq2ci9ri80vilmg8ga0nqn5r2i1dj0l-xf86-input-wacom-0.36.0.drv': 17 dependencies couldn't be built
error: build of '/nix/store/2hq2ci9ri80vilmg8ga0nqn5r2i1dj0l-xf86-input-wacom-0.36.0.drv' failed
```
