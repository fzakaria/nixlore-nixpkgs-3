From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-chess: 3.30.0 -> 3.30.1
Date: Tue, 12 Feb 2019 03:13:16 +0000
Message-ID: <55608.r202468175@nixpkgs.nixlore.dev>
In-Reply-To: <55608@nixpkgs.nixlore.dev>
References: <55608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55608#pullrequestreview-202468175
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Builds and executes fine, [news](https://gitlab.gnome.org/GNOME/gnome-chess/blob/6840646b5b9437e00f81e306f2d86b7deb34074c/NEWS#L4) looks minimal.

However I don't think we have a game engine configured for this.
So the default function isn't complete.

Looks like the default engine fedora uses is [`gnuchess`](https://src.fedoraproject.org/rpms/gnome-chess/blob/master/f/gnome-chess.spec#_21) so maybe we should add an option to include it in path?

Reviewed-by: worldofpeace <worldofpeace@users.noreply.github.com>
