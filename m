From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Polish keyboard layout is not working under Gnome out of the blue
Date: Thu, 05 Jul 2018 13:37:05 +0000
Message-ID: <42987.c402724275@nixpkgs.nixlore.dev>
In-Reply-To: <42987@nixpkgs.nixlore.dev>
References: <42987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42987#issuecomment-402724275
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Opened an upstream issue about the layout viewer crash: https://gitlab.gnome.org/GNOME/libgnomekbd/issues/1

Regarding the issue, it seems to be caused by a line of dashes on the line 500 in `${xkeyboard_config}/share/X11/xkb/symbols/pl` introduced in https://github.com/NixOS/nixpkgs/commit/13fb4458c2e322d1efb39848285afc095e03bd01
