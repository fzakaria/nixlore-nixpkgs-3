From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plex-media-player: remove custom desktopItem
Date: Tue, 30 Apr 2019 11:31:43 +0000
Message-ID: <60444.c487917375@nixpkgs.nixlore.dev>
In-Reply-To: <60444@nixpkgs.nixlore.dev>
References: <60444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60444#issuecomment-487917375
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is installing the icon necessary? I would expect them to install it on their own when they added a desktop file. Are the paths in the desktop file correct? Sometimes project hardcode `/usr/share` there.
