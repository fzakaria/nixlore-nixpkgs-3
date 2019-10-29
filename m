From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-dl: 2019.10.22 -> 2019.10.29
Date: Tue, 29 Oct 2019 09:43:56 +0000
Message-ID: <72203.r308379708@nixpkgs.nixlore.dev>
In-Reply-To: <72203@nixpkgs.nixlore.dev>
References: <72203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72203#pullrequestreview-308379708
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS (2 broken on master)
diff LGTM
most executables seem to work

```
[29 built (2 failed), 72 copied (237.3 MiB), 51.2 MiB DL]
error: build of '/nix/store/swijvi1mr386lca4bdk6w7fad71g3jkk-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/72203
2 package failed to build:
deepin.dde-file-manager plex-media-player

27 package were build:
bomi catt celluloid curseradio deepin.deepin-movie-reborn kodi-cli lollypop minitube mopidy-youtube mpc-qt mpv mpv-with-scripts persepolis python27Packages.pafy python27Packages.youtube-dl python27Packages.youtube-dl-light python37Packages.mps-youtube python37Packages.mpv python37Packages.pafy youtube-dl youtube-dl-light python38Packages.mps-youtube python38Packages.mpv python38Packages.pafy python38Packages.youtube-dl python38Packages.youtube-dl-light ytcc
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
