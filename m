From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphite: make systemd create /run directory for us
Date: Fri, 03 Aug 2018 13:34:20 +0000
Message-ID: <44392.c410255448@nixpkgs.nixlore.dev>
In-Reply-To: <44392@nixpkgs.nixlore.dev>
References: <44392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44392#issuecomment-410255448
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44392&attempt_id=9fbd646e-532c-420f-abf5-283d78647072)

Attempted: tests.graphite

Partial log (click to expand)
```
building '/nix/store/7sg65y7y9s3f8j7rp1zwmi3gns2v5m2i-user-units.drv'...
building '/nix/store/j2v3pvndav247yz7apbmqaqyxsl68d1z-system-units.drv'...
cannot build derivation '/nix/store/figkr99ib6q6vjwn20jzik4wnkdr1afx-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/fhnhdd6ksjxp20wf9y8b8f38mq98slhf-nixos-system-one-18.09.git.770c8cc.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/68bw19ar51nrv020w4m8yiycpfj3pv05-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/m8sf08h7441bkn46mgigirq7cfd9zrpv-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/sdq1rbxi8yh95czpi29m142qwmn5sm4z-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/ksgh7q8hlnsghmm73vs0igqcmaj2z4sr-nixos-test-driver-graphite.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/n7fl2lpar2l9256ricbb21zhqbzbsja6-vm-test-run-graphite.drv': 1 dependencies couldn't be built
error: build of '/nix/store/n7fl2lpar2l9256ricbb21zhqbzbsja6-vm-test-run-graphite.drv' failed
```
