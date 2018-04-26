From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 5.0.4 -> 5.1.0
Date: Thu, 26 Apr 2018 18:21:03 +0000
Message-ID: <39565.c384740960@nixpkgs.nixlore.dev>
In-Reply-To: <39565@nixpkgs.nixlore.dev>
References: <39565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39565#issuecomment-384740960
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39565&attempt_id=5f8bffea-34a6-42ed-9223-c77e9a9d359f)

Attempted: tests.grafana

Partial log (click to expand)
```
cannot build derivation '/nix/store/n8hnf435c0k5z60n8i4a5mci9gr8amzf-system-units.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/zig6mdqly4brbvay4kfrz7h1dh5l5v0l-user-units.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/niidsrcy5kxfg18syxw38q9zqyi3rx61-etc.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/5p62cpd1g0pn5i1g879wvzlr021lfr78-nixos-system-machine-18.09.git.0ee2e8b.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/fh0c791mxda523f19vzfpxqzkz0zzric-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/nd8cac4znpkqgdm990g2lyazqfmiqgx9-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/18waj9zd5aqbkq7vvjxhxr9rblz7c5g6-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/v62jhnz91s6wrazca81mn04vb4kcfz7z-nixos-test-driver-grafana.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/qx44nsgxd74jh3bp07icb8qqv7hfm043-vm-test-run-grafana.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/qx44nsgxd74jh3bp07icb8qqv7hfm043-vm-test-run-grafana.drv' failed
```
