From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babl: 0.1.46 -> 0.1.48
Date: Thu, 17 May 2018 20:23:46 +0000
Message-ID: <40699.c389998662@nixpkgs.nixlore.dev>
In-Reply-To: <40699@nixpkgs.nixlore.dev>
References: <40699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40699#issuecomment-389998662
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40699&attempt_id=ec1b2e81-8ccf-488b-a3c8-f7c662eaceda)

Attempted: gegl_0_3

Partial log (click to expand)
```
shrinking /nix/store/f86k91a6fpp0s9abdh9rac5ni5iw9gaa-gegl-0.3.34/lib/gegl-0.3/seamless-clone-compose.so
shrinking /nix/store/f86k91a6fpp0s9abdh9rac5ni5iw9gaa-gegl-0.3.34/lib/gegl-0.3/npd.so
shrinking /nix/store/f86k91a6fpp0s9abdh9rac5ni5iw9gaa-gegl-0.3.34/lib/gegl-0.3/png-save.so
shrinking /nix/store/f86k91a6fpp0s9abdh9rac5ni5iw9gaa-gegl-0.3.34/lib/gegl-0.3/tiff-load.so
shrinking /nix/store/f86k91a6fpp0s9abdh9rac5ni5iw9gaa-gegl-0.3.34/lib/gegl-0.3/transformops.so
shrinking /nix/store/f86k91a6fpp0s9abdh9rac5ni5iw9gaa-gegl-0.3.34/lib/libgegl-npd-0.3.so
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/f86k91a6fpp0s9abdh9rac5ni5iw9gaa-gegl-0.3.34/lib  /nix/store/f86k91a6fpp0s9abdh9rac5ni5iw9gaa-gegl-0.3.34/bin
patching script interpreter paths in /nix/store/f86k91a6fpp0s9abdh9rac5ni5iw9gaa-gegl-0.3.34
checking for references to /build in /nix/store/f86k91a6fpp0s9abdh9rac5ni5iw9gaa-gegl-0.3.34...
```
