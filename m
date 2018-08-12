From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydra: 2017-11-21 -> 2018-08-07
Date: Sun, 12 Aug 2018 08:52:04 +0000
Message-ID: <44841.c412328509@nixpkgs.nixlore.dev>
In-Reply-To: <44841@nixpkgs.nixlore.dev>
References: <44841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44841#issuecomment-412328509
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44841&attempt_id=d8db3ec0-5870-4153-a5e6-8ee4e1e87c3c)

Attempted: tests.hydra

Partial log (click to expand)
```
cannot build derivation '/nix/store/r0p9ldkkkpdnjwina6wzy912q7gaspf5-system-units.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/g52b9jj44hrq9iiscrg0s7518bgirbmf-user-units.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5h6qbvf7q6dc6bm5jqr55yqsj3p4pqym-etc.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/x6zch7kv1zzski6kz2wi1hfmw9plwbrz-nixos-system-machine-18.09.git.3091d6b.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/ic0v9285621dp6rqdnk5fl4z7jd0bz3x-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/j6sn1f7i8790bxzz5n7g076f9lza0w7q-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/3cw69f9mr4wz2kqvpqqb49mfxhhd9h59-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/4b6w0sld1d0v8iggwv2ywpfaj3b0x97h-nixos-test-driver-hydra-init-localdb.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/fpw0fi4adbz83wlzq305hz3c81fb6fz1-vm-test-run-hydra-init-localdb.drv': 1 dependencies couldn't be built
error: build of '/nix/store/fpw0fi4adbz83wlzq305hz3c81fb6fz1-vm-test-run-hydra-init-localdb.drv' failed
```
