From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldc: 1.5.0 -> 1.7.0
Date: Sat, 06 Jan 2018 21:03:48 +0000
Message-ID: <33532.r87084507@nixpkgs.nixlore.dev>
In-Reply-To: <33532@nixpkgs.nixlore.dev>
References: <33532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33532#pullrequestreview-87084507
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-linux

```
	670 - dmd-testsuite-debug (Failed)
	672 - dmd-testsuite (Failed)
Errors while running CTest
builder for ‘/nix/store/6bv7kndr877r5zpnnm7dz96i5hwjr04d-ldcBuild-0.17.5.drv’ failed with exit code 8
cannot build derivation ‘/nix/store/3a2ic2zbzs9yv64sj5rn6cpfmpgba4rf-ldcUnittests-0.17.5.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/kaqvi2c99c623fbpwp0h4cwkg9124dr2-ldc-0.17.5.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/z78nv3n12b67w4aq54k74gxjjamkwrhq-ldcBuild-1.7.0.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/7jlpmsvg9rqr7ws2fs1mynwa841r3kff-ldcUnittests-1.7.0.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/8jzsb5zdb6dd4l7qslr74s5krw1843pb-ldc-1.7.0.drv’: 2 dependencies couldn't be built
error: build of ‘/nix/store/8jzsb5zdb6dd4l7qslr74s5krw1843pb-ldc-1.7.0.drv’ failed
```
