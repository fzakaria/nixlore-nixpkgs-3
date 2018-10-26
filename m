From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.09] flatpak: 1.0.2 -> 1.0.4 (cherry-picked from master)
Date: Fri, 26 Oct 2018 10:46:23 +0000
Message-ID: <49117.c433367983@nixpkgs.nixlore.dev>
In-Reply-To: <49117@nixpkgs.nixlore.dev>
References: <49117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49117#issuecomment-433367983
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49117&attempt_id=e118cd80-4036-45eb-9bad-56735f28220a)

Attempted: tests.flatpak

Partial log (click to expand)
```
cannot build derivation '/nix/store/z2n5rpv3nfrp04fmd27lgacn5vqrfkd8-system-units.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/w80ghpbhwc7q4plz3wwqmf7xmv81818i-user-units.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/76m90bz9s5hp4n4wkknnrnia1l0qxna7-etc.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/xdjid6sy1xcnzn347dqra320amqpbrfp-nixos-system-machine-18.09.git.564d099.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/8iyka0n7h79hhgb7xmi5ira597qdvx4y-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/0mh33qvaxpikq0yd9n9hldh45bxgdjjn-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/crfsncx6iz4cb00hnhha3r300fpn78b1-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/mw8p18ayxx5mxkw1c1m90qcsg2m30qj5-nixos-test-driver-flatpak.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7adj4z2y6z7dwasgjkrdmpa7fl0xfn9r-vm-test-run-flatpak.drv': 1 dependencies couldn't be built
error: build of '/nix/store/7adj4z2y6z7dwasgjkrdmpa7fl0xfn9r-vm-test-run-flatpak.drv' failed
```
