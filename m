From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spidermonkey_52: 52.7.4 -> 52.8.0
Date: Thu, 17 May 2018 14:02:56 +0000
Message-ID: <40644.c389877601@nixpkgs.nixlore.dev>
In-Reply-To: <40644@nixpkgs.nixlore.dev>
References: <40644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40644#issuecomment-389877601
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40644&attempt_id=d7836de2-6125-49ad-9fb3-c5f39bdcc79e)

Attempted: tests.gjs

Partial log (click to expand)
```
cannot build derivation '/nix/store/1jwm2y1qywpb3sg6rx6rfndhyghmqdww-unit-qemu-guest-agent.service.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/xmdfblqc2d9pkxzw9npxi920gsnazmb7-system-units.drv': 45 dependencies couldn't be built
cannot build derivation '/nix/store/1i5695h8x54jv0vkx6nf8w3wz1pdlsn5-etc.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/sqmlb91zrybjhlw2bjqzrzs8zv8kldbn-nixos-system-machine-18.09.git.7201d6c.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/aizgkr4dlf83l5qcy3iflqybsfc3sjgf-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/aj65yms0vapy54s51kfvqaicsllg1rhi-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/xmmfbd7hsl3jb26vk95xc5vjp32yzg9v-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/4ra3p9cmk5ipvzbjglnbpvfwbfkwzki0-nixos-test-driver-gjs.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/4z2ai99c1lc8r23kk8yrr4qrnbkl6gi2-vm-test-run-gjs.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/4z2ai99c1lc8r23kk8yrr4qrnbkl6gi2-vm-test-run-gjs.drv' failed
```
