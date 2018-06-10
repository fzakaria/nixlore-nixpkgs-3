From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc-snapshot: revive and update to latest 8 snapshot
Date: Sun, 10 Jun 2018 07:35:47 +0000
Message-ID: <41781.c396027965@nixpkgs.nixlore.dev>
In-Reply-To: <41781@nixpkgs.nixlore.dev>
References: <41781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41781#issuecomment-396027965
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41781&attempt_id=4408053e-d835-4b32-8653-e0a9c8f4e6d7)

Attempted: gcc-snapshot

Partial log (click to expand)
```
make[3]: *** [../../../gcc-8-20180608/libgcc/shared-object.mk:36: avx_savms64_s.o] Error 1
make[3]: Leaving directory '/private/tmp/nix-build-gcc-8-20180608.drv-0/build/x86_64-apple-darwin/libgcc'
make[2]: *** [Makefile:16352: all-stage1-target-libgcc] Error 2
make[2]: Leaving directory '/private/tmp/nix-build-gcc-8-20180608.drv-0/build'
make[1]: *** [Makefile:20872: stage1-bubble] Error 2
make[1]: Leaving directory '/private/tmp/nix-build-gcc-8-20180608.drv-0/build'
make: *** [Makefile:21177: bootstrap] Error 2
builder for '/nix/store/s02wwfa7wbhrxd6j8nq34q7lrd8r4z5c-gcc-8-20180608.drv' failed with exit code 2
cannot build derivation '/nix/store/5b288l0fzxc69a0hq8d2p9zhk1m2qk7w-gcc-wrapper-8-20180608.drv': 1 dependencies couldn't be built
error: build of '/nix/store/5b288l0fzxc69a0hq8d2p9zhk1m2qk7w-gcc-wrapper-8-20180608.drv' failed
```
