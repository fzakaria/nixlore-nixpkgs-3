From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xdg/icons: match XCURSOR_PATH spec
Date: Wed, 18 Sep 2019 15:53:15 +0000
Message-ID: <69031.c532748605@nixpkgs.nixlore.dev>
In-Reply-To: <69031@nixpkgs.nixlore.dev>
References: <69031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69031#issuecomment-532748605
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have [`libXcursor 1.2.0`](https://gitlab.freedesktop.org/xorg/lib/libxcursor/commits/libXcursor-1.2.0) which has the aforementioned commit. Though it doesn't change much since gtk already prefers `XDG_DATA_HOME/icons`.
