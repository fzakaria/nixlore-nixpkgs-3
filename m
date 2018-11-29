From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.ase: 3.16.2 -> 3.17.0
Date: Thu, 29 Nov 2018 14:48:43 +0000
Message-ID: <50645.c442860091@nixpkgs.nixlore.dev>
In-Reply-To: <50645@nixpkgs.nixlore.dev>
References: <50645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50645#issuecomment-442860091
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50645&attempt_id=60d6a6e1-4a59-4730-840c-c0058cd30e5e)

Attempted: python3Packages.dftfit

The following builds were skipped because they don't evaluate on aarch64-linux: python2Packages.dftfit

Partial log (click to expand)
```
cannot build derivation '/nix/store/rshdxqhzzx7rr09mwfqzawf7v39cbxkf-yaml-0.8.32.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/vbxbifi73wbyhakvrlhgk37143w2m77k-http-client-tls-0.3.5.3.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/k8sygj23p7xy2nah84lvbhqlkfny3pvp-pandoc-2.2.1.drv': 40 dependencies couldn't be built
cannot build derivation '/nix/store/98n83xfrnqb63armqk98pv2m84yhc00w-rdma-core-21.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ggmdrbpinazfj4m61dy1vyc4x3j5w5w5-openmpi-3.1.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/f89ka1gcna33mvih2paqznygilc401cb-lammps-stable_22Aug2018.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/n3ql8rl9bd46kb1zk7d95jhrmfhqhyh1-python3.7-mpi4py-3.0.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/8ffybnplds4b43wkj85i0khch50scnkb-python3.7-lammps-cython-0.5.7.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/j7nc3wgj1v69yi081pjj2pksl7kpjnr0-python3.7-dftfit-0.4.22.drv': 4 dependencies couldn't be built
error: build of '/nix/store/j7nc3wgj1v69yi081pjj2pksl7kpjnr0-python3.7-dftfit-0.4.22.drv' failed
```
