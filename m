From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-dl: 2019.09.28 -> 2019.10.16
Date: Thu, 17 Oct 2019 03:06:24 +0000
Message-ID: <71213.r302981169@nixpkgs.nixlore.dev>
In-Reply-To: <71213@nixpkgs.nixlore.dev>
References: <71213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71213#pullrequestreview-302981169
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS (2 broken on master)
diff LGTM
executable seems to work

```
[23 built (2 failed), 98 copied (536.3 MiB), 153.5 MiB DL]
error: build of '/nix/store/svcslcc5qvznbjh27431qv9p913h8hb0-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/71213
2 package failed to build:
deepin.dde-file-manager plex-media-player

21 package were build:
bomi celluloid curseradio deepin.deepin-movie-reborn kodi-cli lollypop minitube mopidy-youtube mpc-qt mpv mpv-with-scripts persepolis python27Packages.pafy python27Packages.youtube-dl python27Packages.youtube-dl-light python37Packages.mps-youtube python37Packages.mpv python37Packages.pafy youtube-dl youtube-dl-light ytcc
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
