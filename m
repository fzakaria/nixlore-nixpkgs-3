From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dovecot: 2.3.0.1 -> 2.3.1
Date: Wed, 28 Mar 2018 17:20:59 +0000
Message-ID: <38000.c376966763@nixpkgs.nixlore.dev>
In-Reply-To: <38000@nixpkgs.nixlore.dev>
References: <38000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38000#issuecomment-376966763
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38000&attempt_id=234b89ac-e042-4594-b9b2-9ce3a8e3ed8a)

Attempted: tests.dovecot

Partial log (click to expand)
```
building path(s) ‘/nix/store/1wi432hvvf5ak691kgbafqiiijywx4v6-etc’
building path(s) ‘/nix/store/15ha5vwasfy1dlapnzrjb28p70imyaki-nixos-system-machine-18.09.git.35bb019’
building path(s) ‘/nix/store/8k6hfrli3dbbkwg41dlnr6qkzfj7n80q-closure-info’
/nix/store/aj9rz4k3xvg8q9fzqfnb0q123707zp0n-builder: line 1: .attrs.sh: No such file or directory
builder for ‘/nix/store/vqaq97f8hh42p5nkb438367jri55b7j0-closure-info.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/zjvvx9pm6ip6skgzv51jkbvizg1swaii-run-nixos-vm.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/ymf2iacm5xs4xw3ww8aiqbgcdr6c9585-nixos-vm.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/4d52dg2bfbncs2dgl76w1sdfax0lpf2j-nixos-test-driver-dovecot.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/p5pixcbgdiv701yrlyz1r9rihwxvhriz-vm-test-run-dovecot.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/p5pixcbgdiv701yrlyz1r9rihwxvhriz-vm-test-run-dovecot.drv’ failed
```
