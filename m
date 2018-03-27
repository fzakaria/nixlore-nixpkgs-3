From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Backport: mythtv: 0.27.4 -> 29.1
Date: Tue, 27 Mar 2018 22:41:27 +0000
Message-ID: <37940.c376699427@nixpkgs.nixlore.dev>
In-Reply-To: <37940@nixpkgs.nixlore.dev>
References: <37940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37940#issuecomment-376699427
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37940&attempt_id=c5e74052-cf52-4da0-8937-e9cfdcf662ba)

Attempted: mythtv

Partial log (click to expand)
```
make[2]: Circular libavcodec/acelp_filters.o <- libavcodec/ dependency dropped.
CC      libavcodec/acelp_filters.o
make[2]: Circular libavcodec/acelp_pitch_delay.o <- libavcodec/ dependency dropped.
CC      libavcodec/acelp_pitch_delay.o
make[2]: Circular libavcodec/acelp_vectors.o <- libavcodec/ dependency dropped.
CC      libavcodec/acelp_vectors.o
make[2]: Circular libavcodec/adpcm.o <- libavcodec/ dependency dropped.
CC      libavcodec/adpcm.o
building of '/nix/store/f2xsfkw2ncnwkibvn3d0w6qicppcyppm-mythtv-29.1.drv' timed out after 3600 seconds
[31;1merror:[0m build of '/nix/store/f2xsfkw2ncnwkibvn3d0w6qicppcyppm-mythtv-29.1.drv' failed
```
