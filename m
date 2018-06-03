From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freecad: 0.16.6712 -> 0.17
Date: Sun, 03 Jun 2018 13:42:03 +0000
Message-ID: <41139.c394163286@nixpkgs.nixlore.dev>
In-Reply-To: <41139@nixpkgs.nixlore.dev>
References: <41139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41139#issuecomment-394163286
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41139&attempt_id=538710a9-b039-40c6-a676-ff53ab999ad2)

Attempted: medfile, freecad

Partial log (click to expand)
```
cannot build derivation '/nix/store/942ri0w34cs6v74w12hv7dzcykvphv84-opencascade-oce-0.17.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/w4sfqp00fzwl1xxc8raqwn912dp86rny-pyside-apiextractor-0.10.10.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ss2sllgbs2kvdfg9mh45cpx9gmznnw9j-soqt-1.5.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/89jhlbivzbi946y4qks8nz4k5d4lmsq9-pyside-generatorrunner-0.6.16.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/v0iy3mndxsfhd57blw42zpnqgzhwizg3-python2.7-pivy-20101207.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/4f8r0ad7n5r9wdixvqgq70g73hvd68rp-python2.7-pyside-shiboken-1.2.4.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/83csjs3675wc0y8q3x4lwgcwjglnbpih-python2.7-pyside-1.2.4.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/823pg57vwdg9kaqj62ri5bdhj91d5j69-python2.7-pyside-tools-0.2.15.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/v7g4bdjrvk379kn8fb2ixfc0z58v4fwm-freecad-0.17.drv': 7 dependencies couldn't be built
error: build of '/nix/store/v7g4bdjrvk379kn8fb2ixfc0z58v4fwm-freecad-0.17.drv' failed
```
