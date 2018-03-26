From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.tarsum: Fix upstream import
Date: Mon, 26 Mar 2018 16:56:05 +0000
Message-ID: <37877.c376236182@nixpkgs.nixlore.dev>
In-Reply-To: <37877@nixpkgs.nixlore.dev>
References: <37877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37877#issuecomment-376236182
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37877&attempt_id=17855c4e-3874-4c3d-97a6-a74c595eeac0)

Attempted: tests.docker-tools

Partial log (click to expand)
```
building '/nix/store/wnkrhnja4s6jggarsc8lkg5dfp6d3mwz-etc.drv'...
Cooking the image...
building '/nix/store/qskpy67n0lzlfwvwdkyb8r0ibq5jrp2h-nixos-system-docker-18.09.git.4874ce1.drv'...
Finished.
building '/nix/store/bvjvnd1d915ym0v7g040mxz84ijr9bvi-closure-info.drv'...
building '/nix/store/nxga4n9226qhmzqv1x8miq4cs46rxs8h-run-nixos-vm.drv'...
building '/nix/store/xksv5injlf3ngssqspxcifnhwpgrnj2k-nixos-vm.drv'...
cannot build derivation '/nix/store/w3vn9jld1sfk6c648dx5j8kg19g0igll-nixos-test-driver-docker-tools.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/38svrbaiqvx7yr3vca26767zvi48wmpk-vm-test-run-docker-tools.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/38svrbaiqvx7yr3vca26767zvi48wmpk-vm-test-run-docker-tools.drv' failed
```
