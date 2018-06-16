From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update libressl
Date: Sat, 16 Jun 2018 03:42:31 +0000
Message-ID: <42081.c397783676@nixpkgs.nixlore.dev>
In-Reply-To: <42081@nixpkgs.nixlore.dev>
References: <42081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42081#issuecomment-397783676
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42081&attempt_id=18f013bf-2856-4fa6-b02f-d85f36add376)

Attempted: tests.buildbot, tests.hibernate

The following builds were skipped because they don't evaluate on aarch64-linux: tests.statsd

Partial log (click to expand)
```
cannot build derivation '/nix/store/djysy4f343m5fxr854ggf32jgqfkk3ip-nixos-test-driver-buildbot.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/qmrawpz877pkw7mckib1n296gzzd5kba-vm-test-run-buildbot.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/6i1z1ij8rpqrj81sgl645szcwki3h3m9-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/fz7sqhpgrxsmjk963wb6ny1rnm0fn2z0-nixos-system-machine-18.09.git.0e0002c.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/4p27629297aal7qc6i5d6718nn1rr44k-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/6glp014mjs3xg6jxkj5v1yi59vnvb2c4-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/mdklw0i0nazi5qwvivgkw0cqjlpxd8va-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/zxckxq59yjsxb0yafg96xr7yxnf1h76x-nixos-test-driver-hibernate.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/6w2k50a38c917vr6mpqhyv80kjv735bh-vm-test-run-hibernate.drv': 1 dependencies couldn't be built
error: build of '/nix/store/6w2k50a38c917vr6mpqhyv80kjv735bh-vm-test-run-hibernate.drv', '/nix/store/qmrawpz877pkw7mckib1n296gzzd5kba-vm-test-run-buildbot.drv' failed
```
