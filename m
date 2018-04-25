From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/keymap: wait for xdotool to succeed
Date: Wed, 25 Apr 2018 09:09:30 +0000
Message-ID: <39473.c384217829@nixpkgs.nixlore.dev>
In-Reply-To: <39473@nixpkgs.nixlore.dev>
References: <39473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39473#issuecomment-384217829
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39473&attempt_id=4fd4a13e-de63-4f34-83c4-0651494630dc)

Attempted: tests.keymap.dvorak

Partial log (click to expand)
```
cannot build derivation '/nix/store/g2psf8cpvdj7l15hxfgj5vd2gf145y08-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/kdg66d86l6nbswjblgydsb4h7c86dkrs-stage-1-init.sh.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/mz477nswb8ykyqxl8gmkd0jy59y58bn5-initrd.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/i6w768pnyr6sx9v73v3wi5jlpbqh28jf-nixos-system-machine-18.09.git.f74e791.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/4blx75kgh8vngr3c5fy0lr6sxyigkfa6-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/r2rl94j26plsm2xcwdza4xqdik7qw36c-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/89yw8p3imnmqp8ny40ca22bh12sadalj-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/a83h4j8szr4s55ynzlhxq66vjynzia49-nixos-test-driver-keymap-dvorak.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/k4rb353r4ddkjq66gvd5dns0ypsffzcg-vm-test-run-keymap-dvorak.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/k4rb353r4ddkjq66gvd5dns0ypsffzcg-vm-test-run-keymap-dvorak.drv' failed
```
