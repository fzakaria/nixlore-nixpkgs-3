From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add user channels to the default nix path
Date: Mon, 02 Apr 2018 19:53:20 +0000
Message-ID: <38351.c378025185@nixpkgs.nixlore.dev>
In-Reply-To: <38351@nixpkgs.nixlore.dev>
References: <38351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38351#issuecomment-378025185
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38351&attempt_id=3f9fcf35-96d6-4e44-aef4-b9e570cc83c6)

Attempted: tests.login

Partial log (click to expand)
```
building '/nix/store/5f6sg61k08mky7xfks58xxh7ny9haizx-user-units.drv'...
building '/nix/store/5ccyn39apv4hk38jw9grlwigzk5i0rwk-etc.drv'...
cannot build derivation '/nix/store/xlisrcfmvhlk44vwg37wszrn9z9kaby3-initrd.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/kahjcshbwr9m8w001l2vib64mjrmcn0y-nixos-system-machine-18.09.git.3ac6fb5.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/m6wkd7d9ikfwzjq99f587vdvln8fljgr-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/mf036yplrxjhc20jss455wwrrbw5b2q8-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/ap4079ypmx01hiq4dn89wz4wrxgbna7j-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/q8xd52l1lbdb8955s159jjiajzdp51pj-nixos-test-driver-login.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/f7kj3ygsflqxc4q4h2mhxm36svzq4hcz-vm-test-run-login.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/f7kj3ygsflqxc4q4h2mhxm36svzq4hcz-vm-test-run-login.drv' failed
```
