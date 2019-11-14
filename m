From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] plex-media-player: 2.40.0.1007 -> 2.55.0.1069 + update script
Date: Thu, 14 Nov 2019 20:43:46 +0000
Message-ID: <68938.c554071175@nixpkgs.nixlore.dev>
In-Reply-To: <68938@nixpkgs.nixlore.dev>
References: <68938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68938#issuecomment-554071175
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build is currently blocked by #72384.

I'm currently experimenting with building this package with Qt 5.12 to get a working build.
It's not officially supported (see plexinc/plex-media-player#802), but working fine so far.
There are also less graphical glitches when running under wayland.
