From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpd: add NixOS tests
Date: Wed, 04 Jul 2018 17:07:19 +0000
Message-ID: <42118.c402528212@nixpkgs.nixlore.dev>
In-Reply-To: <42118@nixpkgs.nixlore.dev>
References: <42118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42118#issuecomment-402528212
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42118&attempt_id=46fb5a5b-a573-43c8-b7ed-3114c171492c)

Attempted: tests.mpd

Partial log (click to expand)
```
cannot build derivation '/nix/store/zyvmbby6cqhrmfg7vardjjzmap1y99vj-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2k9aky7bq6f0v564yqzaa0pkss3gvfg0-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/c8ib7zx2ypmmj2m6kx4560w6345mg5nh-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/l1m2ay3jm7y5gkzpiz547m8lj6hk5xfd-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/0pxc80mwr9h6bdaq7n74wh156xmlpc79-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/jl957g1m7lkllkmqph8jadbl4k44gm4n-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/jvlgfi0h2lfn5dj5jrcr2z4q63qzjb36-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/gxi9d1s95a05z3r37nac1g3zk8klppx4-nixos-test-driver-mpd.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/lnh3rhq9zjslq88pa6xcza6g095y2nh2-vm-test-run-mpd.drv': 1 dependencies couldn't be built
error: build of '/nix/store/lnh3rhq9zjslq88pa6xcza6g095y2nh2-vm-test-run-mpd.drv' failed
```
