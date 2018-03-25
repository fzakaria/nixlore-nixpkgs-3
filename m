From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pgmanage 10.1.1
Date: Sun, 25 Mar 2018 14:17:37 +0000
Message-ID: <36452.c375973873@nixpkgs.nixlore.dev>
In-Reply-To: <36452@nixpkgs.nixlore.dev>
References: <36452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36452#issuecomment-375973873
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36452&attempt_id=319cc36d-df1f-4889-af90-1d431bbd6cae)

Attempted: tests.pgmanage

Partial log (click to expand)
```
building path(s) ‘/nix/store/rgdkkgg9z5aaml220m9nfky9s92rjjqg-etc’
building path(s) ‘/nix/store/f03214i84w7gi6w5q7lrqk2clmichpnq-nixos-system-one-18.09.git.075bd49’
building path(s) ‘/nix/store/r95bl6iq4c9gr0afn2qigrpi4wv6jys8-closure-info’
/nix/store/aj9rz4k3xvg8q9fzqfnb0q123707zp0n-builder: line 1: .attrs.sh: No such file or directory
builder for ‘/nix/store/9ay007y6xi7y0n44yr9x6vasd6ilcyks-closure-info.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/zwwwjnp19ci1n9lyyiys3w2rdg41mgfd-run-nixos-vm.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/428yk8xxyl36p8akvkf2ra85qhppfcd3-nixos-vm.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/0mrl6wy4y0j7k27bzh4jhs0z4fzi48i4-nixos-test-driver-pgmanage.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/crf8jd59vfvh2m3h9r4agmly6c9a56xl-vm-test-run-pgmanage.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/crf8jd59vfvh2m3h9r4agmly6c9a56xl-vm-test-run-pgmanage.drv’ failed
```
