From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Programs using gdk_pixbuf 2.38 crash with 2.36 loaders from system
Date: Fri, 15 Mar 2019 22:12:40 +0000
Message-ID: <54278.c473457541@nixpkgs.nixlore.dev>
In-Reply-To: <54278@nixpkgs.nixlore.dev>
References: <54278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54278#issuecomment-473457541
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unhappily using the `gnome-3.2` branch from #57027 that does have `gdk_pixbuf` `2.38.1` won't fix the `qiv` segfault, and neither will updating `qiv` to `2.3.2` on top of that (or on top of the current `2.38.0`). Would that be a bug in `gdk_pixbuf`, or some bit rot in `qiv` ? Should I open a new issue, or is it the same?
