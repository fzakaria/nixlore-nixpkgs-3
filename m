From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acme service: generate a CA for self-signed certificate
Date: Thu, 05 Apr 2018 12:36:21 +0000
Message-ID: <38372.c378920846@nixpkgs.nixlore.dev>
In-Reply-To: <38372@nixpkgs.nixlore.dev>
References: <38372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38372#issuecomment-378920846
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38372&attempt_id=49470b0d-35f7-404b-8a30-17e5312ac2e8)

Attempted: tests.acme

Partial log (click to expand)
```
cannot build derivation ‘/nix/store/sl23xd70b2bgwdbsbzypmsqxs6vr7fvg-nixos-vm.drv’: 1 dependencies couldn't be built
building path(s) ‘/nix/store/fh86kc2fz32cjp482mckmzhq0fjjx9di-nixos-system-letsencrypt-18.09.git.87dbf56’
building path(s) ‘/nix/store/a0mlbbkvlvpba3q73yyjc9qlrpir91ch-closure-info’
/nix/store/aj9rz4k3xvg8q9fzqfnb0q123707zp0n-builder: line 1: .attrs.sh: No such file or directory
builder for ‘/nix/store/5v9x1rpshqlajvcig22fgj6x8nlld6l2-closure-info.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/205vfldd1xx0kyhn8n95ws761cmy6m0l-run-nixos-vm.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/wkkkrbq2f40x0926n0xfnxgcp03mbdr1-nixos-vm.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/6fy0hiwfgzf23dfg7bxdpqzbgjsc8yaw-nixos-test-driver-acme.drv’: 3 dependencies couldn't be built
cannot build derivation ‘/nix/store/6y0c5fck47rqwm1ra41ldzazmf5kgvsg-vm-test-run-acme.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/6y0c5fck47rqwm1ra41ldzazmf5kgvsg-vm-test-run-acme.drv’ failed
```
