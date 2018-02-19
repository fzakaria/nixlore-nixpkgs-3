From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos: labels part 2
Date: Mon, 19 Feb 2018 14:38:11 +0000
Message-ID: <34795.c366711443@nixpkgs.nixlore.dev>
In-Reply-To: <34795@nixpkgs.nixlore.dev>
References: <34795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34795#issuecomment-366711443
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34795&attempt_id=23af4e94-5ee3-4af9-99e7-64fc29182a3b)

Partial log (click to expand)
```
cannot build derivation '/nix/store/lgh8d9vgijr49gmmf7j1mxcbjjz5brm4-system-units.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/k73qsj7f0jd13ss7fmjcmlp4ldazii0y-user-units.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/aabyyvfx4n57xglhcll1iz512zn3l6nv-etc.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/nx8db9v8dvq6x3gmnkzwkf6g8yiav7p7-nixos-system-machine--18.03.git.225a5a9.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/nx0zyk2bxpgbpckzhn17ygbmihns1230-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3g3lmgkvxkdkvllp4n7w6pg6wzidnvvn-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/f2mxq78glmv15h27y1ciadv9q40abqs4-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/x2kngbr5kmfwwcxx54jgpa0924diy7hq-nixos-test-driver-installer-simple.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/c0gbpwlsax5gj5i45lv9igv65j9vzx8z-vm-test-run-installer-simple.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/c0gbpwlsax5gj5i45lv9igv65j9vzx8z-vm-test-run-installer-simple.drv' failed
```
