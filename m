From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renpy: 6.99.14.3 -> 7.0.0
Date: Wed, 06 Jun 2018 00:47:34 +0000
Message-ID: <41515.c394904917@nixpkgs.nixlore.dev>
In-Reply-To: <41515@nixpkgs.nixlore.dev>
References: <41515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41515#issuecomment-394904917
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41515&attempt_id=30f3cda2-631f-4ea5-ad6a-891b9550895d)

Attempted: renpy

Partial log (click to expand)
```
                 from memoryviewattrs.cpp:580:
/nix/store/mw19w3iwk7dnww2m5qfnhzcm227nzbba-python2.7-numpy-1.14.3/lib/python2.7/site-packages/numpy/core/include/numpy/npy_1_7_deprecated_api.h:15:2: warning: #warning "Using deprecated NumPy API, disable it by " "#defining NPY_NO_DEPRECATED_API NPY_1_7_API_VERSION" [-Wcpp]
 #warning "Using deprecated NumPy API, disable it by " \
  ^~~~~~~
acquired default
acquired Global_A
building of '/nix/store/n3pfmiijz0b0gz8kv518ns8k9hmp32j2-python2.7-Cython-0.28.2.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/8rmh11957gfisqh1cb27gxcav5dlxz6c-python2.7-pygame_sdl2-2.1.0-6.99.14.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/1d9da4mf41bqcfkkfp0nigp2vl6k1453-renpy-7.0.0.drv': 2 dependencies couldn't be built
error: build of '/nix/store/1d9da4mf41bqcfkkfp0nigp2vl6k1453-renpy-7.0.0.drv' failed
```
