From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] misc pkgs: Fewer cross attrs
Date: Thu, 10 May 2018 16:57:26 +0000
Message-ID: <40291.c388115556@nixpkgs.nixlore.dev>
In-Reply-To: <40291@nixpkgs.nixlore.dev>
References: <40291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40291#issuecomment-388115556
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40291&attempt_id=6cb1d02c-e928-4b99-b6c2-ae82b1acc2eb)

Attempted: SDL, SDL2, freetype, libdrm

Partial log (click to expand)
```

Alternatively, you may set the environment variables I915_CFLAGS
and I915_LIBS to avoid the need to call pkg-config.
See the pkg-config man page for more details.
builder for '/nix/store/r6wgs59f06a6imh60fgwiafyqch8p3hz-mesa-noglu-17.3.8.drv' failed with exit code 1
cannot build derivation '/nix/store/wy1hg60im38zxgrq14grvq48c7kb229q-libGL-1.0.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7dl0lw9a2gkblcfvx5rqyvybwcjib16c-SDL2-2.0.8.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/cfaw35pm71hx63xx4i6g17w5rxzsx9sf-glu-9.0.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bl7b8nys6bvmgm1rg5ihcl8ggayzgzp2-SDL-1.2.15.drv': 2 dependencies couldn't be built
error: build of '/nix/store/7dl0lw9a2gkblcfvx5rqyvybwcjib16c-SDL2-2.0.8.drv', '/nix/store/bl7b8nys6bvmgm1rg5ihcl8ggayzgzp2-SDL-1.2.15.drv' failed
```
