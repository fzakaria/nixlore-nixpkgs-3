From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glfw: 3.3 -> 3.3.1
Date: Sun, 12 Jan 2020 23:23:52 +0000
Message-ID: <77072.c573469506@nixpkgs.nixlore.dev>
In-Reply-To: <77072@nixpkgs.nixlore.dev>
References: <77072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77072#issuecomment-573469506
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-review` output:

```
error: build of '/nix/store/l6vwak4ybw84ihy012zl0xv27nry6y9a-arrayfire-3.6.4.drv' failed: builder for '/nix/store/l6vwak4ybw84ihy012zl0xv27nry6y9a-arrayfire-3.6.4.drv' failed with exit code 2
builder for '/nix/store/l6vwak4ybw84ihy012zl0xv27nry6y9a-arrayfire-3.6.4.drv' failed with exit code 1; last 10 log lines:
  [  1%] Built target cpu_sort_by_key_ushort
  [  1%] Built target cpu_sort_by_key_double
  [  1%] Built target cpu_sort_by_key_int
  [  1%] Built target cpu_sort_by_key_float
  [  1%] Built target cpu_sort_by_key_uintl
  [  1%] Built target cpu_sort_by_key_short
  [  1%] Built target cpu_sort_by_key_uchar
  [  1%] Built target cpu_sort_by_key_char
  make: *** [Makefile:152: all] Error 2
  builder for '/nix/store/l6vwak4ybw84ihy012zl0xv27nry6y9a-arrayfire-3.6.4.drv' failed with exit code 2
cannot build derivation '/nix/store/wa91wn5jp6nclskvknr77zgcg19fkskz-forge-1.0.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/6x12lcs39d6x5758sx8nv22ybgzi8xp9-env.drv': 1 dependencies couldn't be built
[27 built (1 failed), 213 copied (9261.4 MiB), 204.6 MiB DL]
error: build of '/nix/store/6x12lcs39d6x5758sx8nv22ybgzi8xp9-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/77072
1 package failed to build:
forge

11 package built:
ccextractor embree2 glfw glslviewer goxel idrisPackages.glfw io luxcorerender tev vcv-rack vlang
```

The only error looks unrelated.

`goxel` starts and works fine.

Merging.
