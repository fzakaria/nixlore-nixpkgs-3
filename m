From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdvbpsi: 1.3.2 -> 1.3.3
Date: Fri, 27 Sep 2019 20:14:23 +0000
Message-ID: <69662.r294541738@nixpkgs.nixlore.dev>
In-Reply-To: <69662@nixpkgs.nixlore.dev>
References: <69662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69662#pullrequestreview-294541738
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS (1 broken on master)
diff LGTM

```
[16 built (1 failed), 122 copied (361.3 MiB), 77.0 MiB DL]
error: build of '/nix/store/wyrr8pclpmpk7l7a8ssf5yls0rfb6964-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/69662
1 package are marked as broken and were skipped:
tomahawk

1 package failed to build:
obs-linuxbrowser

13 package were build:
cantata elisa libdvbpsi libsForQt5.phonon-backend-vlc vlc libsForQt511.phonon-backend-vlc libsForQt511.vlc megaglest minitube obs-studio phonon-backend-vlc strawberry tribler
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
