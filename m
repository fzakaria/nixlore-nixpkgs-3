From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux_testing_bcachefs: 4.16.2018.08.03 -> 4.18.2018.08.31
Date: Thu, 30 Aug 2018 10:06:56 +0000
Message-ID: <45774.c417265862@nixpkgs.nixlore.dev>
In-Reply-To: <45774@nixpkgs.nixlore.dev>
References: <45774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45774#issuecomment-417265862
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45774&attempt_id=b98efb0f-9c81-45f6-b403-bc08a7b4e1b9)

Attempted: linux_testing_bcachefs

Partial log (click to expand)
```
  CC [M]  drivers/gpu/drm/nouveau/nv84_fence.o
  CC [M]  drivers/gpu/drm/nouveau/nvc0_fence.o
  LD [M]  drivers/gpu/drm/nouveau/nouveau.o
  AR      drivers/gpu/drm/built-in.a
  AR      drivers/gpu/built-in.a
  AR      drivers/built-in.a
make[1]: *** [Makefile:146: sub-make] Error 2
make: *** [Makefile:24: __sub-make] Error 2
builder for '/nix/store/n4z5jwqy1cggpwrkzvfpv8knvlxyz3qp-linux-4.18.2018.08.21.drv' failed with exit code 2
error: build of '/nix/store/n4z5jwqy1cggpwrkzvfpv8knvlxyz3qp-linux-4.18.2018.08.21.drv' failed
```
