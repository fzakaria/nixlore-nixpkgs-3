From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] plex-media-player: 2.40.0.1007 -> 2.55.0.1069 + update script
Date: Thu, 14 Nov 2019 21:20:59 +0000
Message-ID: <68938.c554085195@nixpkgs.nixlore.dev>
In-Reply-To: <68938@nixpkgs.nixlore.dev>
References: <68938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68938#issuecomment-554085195
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kylewlacy I pushed the latest upstream version which got released today. It sadly currently doesn't build on master due to the mentioned issue.

If anyone wants to try a Qt 5.12 build, I pushed a branch here:
[B4dM4n:plex-media-player-qt512](https://github.com/NixOS/nixpkgs/compare/master...B4dM4n:plex-media-player-qt512)
```
nix run -f https://github.com/B4dM4n/nixpkgs/archive/plex-media-player-qt512.tar.gz plex-media-player -c plexmediaplayer
```
