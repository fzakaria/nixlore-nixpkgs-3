From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xdg/icons: match XCURSOR_PATH spec
Date: Wed, 18 Sep 2019 16:30:13 +0000
Message-ID: <69031.c532763174@nixpkgs.nixlore.dev>
In-Reply-To: <69031@nixpkgs.nixlore.dev>
References: <69031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69031#issuecomment-532763174
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks good. A comment about how these values are derived would help posterity! e.g. my understanding is that we have to manually set XCURSOR_PATH to look in the places that the icon spec specifies.

Note that the directories in https://www.x.org/releases/current/doc/man/man3/Xcursor.3.xhtml are out of date, but probably because they need to update the docs on their server.
i.e the man page has it substituted in https://gitlab.freedesktop.org/xorg/lib/libxcursor/blob/master/man/Xcursor.man#L143
