From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/gnome3: switch to lightdm
Date: Sat, 09 Jun 2018 14:57:59 +0000
Message-ID: <41742.c395975685@nixpkgs.nixlore.dev>
In-Reply-To: <41742@nixpkgs.nixlore.dev>
References: <41742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41742#issuecomment-395975685
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41742&attempt_id=f30974b5-2133-4363-b16c-4edef8fd1ffb)

Attempted: tests.gnome3

Partial log (click to expand)
```
cannot build derivation '/nix/store/8cvz1dbinqhcs26vcphdahhhn2zdbw6q-system-units.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/6ikgs3hx44p3n291c99mnd885jz75fa8-user-units.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/qivxwqxrx2gily9l4x2xdhvg43q3zgyg-etc.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/nlvz6mwr9jkgvi4k3kapw27pahz598sx-nixos-system-machine-18.09.git.76b9520.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/x4319fs2ahym309y630jpmkq60lkmy7d-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/mzs8q3zg98ghqwki5rzjs55sf07yhahq-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/y74ri07x78m4a650x1hm9ak28d704rp3-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/0br80n9k8az61la8chnq5w9vyxxhj65a-nixos-test-driver-gnome3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/saw0fygqx438gggr2m7jg6v2agb5va2q-vm-test-run-gnome3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/saw0fygqx438gggr2m7jg6v2agb5va2q-vm-test-run-gnome3.drv' failed
```
