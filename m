From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-mptcp: enable advanced schedulers
Date: Fri, 04 May 2018 21:35:29 +0000
Message-ID: <39541.c386741393@nixpkgs.nixlore.dev>
In-Reply-To: <39541@nixpkgs.nixlore.dev>
References: <39541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39541#issuecomment-386741393
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39541&attempt_id=1df0cf01-cc1a-4b82-96a5-b18f68b33270)

Attempted: linux_mptcp

Partial log (click to expand)
```
  CC [M]  drivers/gpu/drm/nouveau/nvkm/subdev/timer/nv40.o
  CC [M]  drivers/gpu/drm/nouveau/nvkm/subdev/timer/nv41.o
  CC [M]  drivers/gpu/drm/nouveau/nvkm/subdev/timer/gk20a.o
  CC [M]  drivers/gpu/drm/nouveau/nvkm/subdev/top/base.o
  CC [M]  drivers/gpu/drm/nouveau/nvkm/subdev/top/gk104.o
  CC [M]  drivers/gpu/drm/nouveau/nvkm/subdev/volt/base.o
  CC [M]  drivers/gpu/drm/nouveau/nvkm/subdev/volt/gpio.o
  CC [M]  drivers/gpu/drm/nouveau/nvkm/subdev/volt/nv40.o
building of '/nix/store/4c8lcmz0jsb0krj3hcs285p5wl5p4zwa-linux-4.9.60-mptcp_v0.93.drv' timed out after 3600 seconds
error: build of '/nix/store/4c8lcmz0jsb0krj3hcs285p5wl5p4zwa-linux-4.9.60-mptcp_v0.93.drv' failed
```
