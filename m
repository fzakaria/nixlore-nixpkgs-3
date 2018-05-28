From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add video recording to NixOS VM tests
Date: Mon, 28 May 2018 08:08:31 +0000
Message-ID: <41165.c392453137@nixpkgs.nixlore.dev>
In-Reply-To: <41165@nixpkgs.nixlore.dev>
References: <41165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41165#issuecomment-392453137
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41165&attempt_id=c89efbdf-a925-4f53-a8c6-4135d111ff2c)

Attempted: qemu_test

Partial log (click to expand)
```
36 makeWrapper /nix/store/pzdxl08js43135hc4c28id1a6fna4sqr-hook/nix-support/setup-hook
99 _callImplicitHook /nix/store/7b2p80jk29w7jz2d907nsbpqgxr1zk98-stdenv-linux/setup
117 _eval /nix/store/7b2p80jk29w7jz2d907nsbpqgxr1zk98-stdenv-linux/setup
44 runHook /nix/store/7b2p80jk29w7jz2d907nsbpqgxr1zk98-stdenv-linux/setup
1088 installPhase /nix/store/7b2p80jk29w7jz2d907nsbpqgxr1zk98-stdenv-linux/setup
1283 genericBuild /nix/store/7b2p80jk29w7jz2d907nsbpqgxr1zk98-stdenv-linux/setup
2 main /nix/store/9krlzvny65gdc8s7kpb6lkx8cd02c25b-default-builder.sh

builder for '/nix/store/9kjkkxzdj3n3imw1k1mpg73axzrip86z-qemu-for-nixos-tests-2.12.0.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/9kjkkxzdj3n3imw1k1mpg73axzrip86z-qemu-for-nixos-tests-2.12.0.drv' failed
```
