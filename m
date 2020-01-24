From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mopidy-mpris: init at 3.0.1 mopidy-somafm: init at 2.0.0 mopidy-youtube: 2.0.2 -> 3.0 mopidy-gmusic: 3.0.0 -> 4.0.0
Date: Fri, 24 Jan 2020 09:41:16 +0000
Message-ID: <78361.r347838565@nixpkgs.nixlore.dev>
In-Reply-To: <78361@nixpkgs.nixlore.dev>
References: <78361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78361#pullrequestreview-347838565
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

please take a look at package failures:

```
[15 built (6 failed), 14 copied (20.9 MiB), 4.6 MiB DL]
error: build of '/nix/store/gznv1kjf542cb5dv02dl5ayx3jffwjyf-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/78361
7 package failed to build:
mopidy-moped mopidy-mopify mopidy-musicbox-webclient mopidy-soundcloud mopidy-spotify mopidy-spotify-tunigo mopidy-youtube

8 package built:
mopidy mopidy-gmusic mopidy-mpd mopidy-mpris mopidy-somafm python27Packages.pykka python37Packages.pykka python38Packages.pykka
```

most have similar error:
```
  Processing ./Mopidy_Spotify-3.1.0-py2.py3-none-any.whl
  ERROR: Could not find a version that satisfies the requirement Mopidy>=2.0 (from Mopidy-Spotify==3.1.0) (from versions: none)
  ERROR: No matching distribution found for Mopidy>=2.0 (from Mopidy-Spotify==3.1.0)
```
