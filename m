From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.imageio: 2.5.0 -> 2.6.1
Date: Wed, 23 Oct 2019 16:27:20 +0000
Message-ID: <71787.r306025212@nixpkgs.nixlore.dev>
In-Reply-To: <71787@nixpkgs.nixlore.dev>
References: <71787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71787#pullrequestreview-306025212
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS (failures are unrelated python38 issues)

```
[5 built (2 failed), 5 copied (0.2 MiB), 0.1 MiB DL]
error: build of '/nix/store/s39q02cm7ygp8a8glvbg1cbkyczgzkzx-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/71787
3 package failed to build:
python38Packages.handout python38Packages.imageio python38Packages.moviepy

4 package were build:
python27Packages.imageio python37Packages.handout python37Packages.imageio python37Packages.moviepy
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
