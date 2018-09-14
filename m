From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] CodiMD: init at 1.2.0, add module & test
Date: Fri, 14 Sep 2018 20:47:59 +0000
Message-ID: <46655.c421480071@nixpkgs.nixlore.dev>
In-Reply-To: <46655@nixpkgs.nixlore.dev>
References: <46655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46655#issuecomment-421480071
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46655&attempt_id=e38d37a0-a99a-4324-a092-dc88ec303918)

Attempted: tests.codimd

Partial log (click to expand)
```
cannot build derivation '/nix/store/kjpmh0m9mfndvrafh0hj8anx6rgzid5y-nixos-system-codimdSqlite-19.03.git.192a707.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/gfh1v4m8a9h6amlhw7qvrxkblgw8qbqk-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wwnrz6kgqfvwma831bxlmvkaaagq84b7-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7rijp4mymzqkqkp9pm3jdycwv9s2y3pr-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/90ivxq2dyx29i21cgkph5k1i6d855fkx-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/0glbdw2k5rm3i3mi8gcf02kqazaj7bpi-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/prdck5m9snnarswqy09w6xpymrp3va21-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/lisdaj6idvr66hnfldg591bhgg4rja27-nixos-test-driver-codimd.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/77g0jsn6s6m5ih6hzfwklnxamq6wbdy2-vm-test-run-codimd.drv': 1 dependencies couldn't be built
error: build of '/nix/store/77g0jsn6s6m5ih6hzfwklnxamq6wbdy2-vm-test-run-codimd.drv' failed
```
