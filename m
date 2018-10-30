From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Collecting systemd units execution times in NixOS tests
Date: Tue, 30 Oct 2018 11:10:53 +0000
Message-ID: <47883.c434260106@nixpkgs.nixlore.dev>
In-Reply-To: <47883@nixpkgs.nixlore.dev>
References: <47883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47883#issuecomment-434260106
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47883&attempt_id=268d24ef-0cbd-4cf2-bc0a-8427749301da)

Attempted: tests.boot, tests.postgresql.postgresql100

Partial log (click to expand)
```
cannot build derivation '/nix/store/93szzfs3cifbsnk8pmx48pnym6afdywc-user-units.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/xzbccxrfmb9zbp44jalf8j399naxs475-etc.drv': 6 dependencies couldn't be built
building '/nix/store/lpsys4kd6ndxvw1wbs3jia05z7mgb1gc-install-grub.sh.drv'...
cannot build derivation '/nix/store/jqfip6gzjnaxh0mh4hrr2g43cc9134ap-nixos-system-machine-19.03.git.1bf9bcc.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/0d0aqm5sa6c712nj9z29l0gr3zh6k7mk-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/4g20zpg7sarbbhr8ldg0cvp791f9zidk-run-nixos-vm.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/15pha3zhzal3xc7b76g0pwqyh0n8cm05-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/fvr9mr4fn0671ihm2x1q0wbyjz1cpkp4-nixos-test-driver-postgresql100.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/wz601fzg126jsc9ag5fc8dgdz4qy9hnw-vm-test-run-postgresql100.drv': 1 dependencies couldn't be built
error: build of '/nix/store/wz601fzg126jsc9ag5fc8dgdz4qy9hnw-vm-test-run-postgresql100.drv' failed
```
