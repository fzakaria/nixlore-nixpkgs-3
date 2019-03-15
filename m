From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Programs using gdk_pixbuf 2.38 crash with 2.36 loaders from system
Date: Fri, 15 Mar 2019 20:46:16 +0000
Message-ID: <54278.c473435532@nixpkgs.nixlore.dev>
In-Reply-To: <54278@nixpkgs.nixlore.dev>
References: <54278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54278#issuecomment-473435532
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that `gdk_pixbuf` since made a `2.38.1` release that prominently include a fix for a JPEG2000 OOM bug as well as many other bug. I tried to "just" update the version in `nixpkgs`, but at least one of the patches used by the nix recipe doesn't apply anymore.

@jtojnar You've been maintaining `gdk_pixbuf` so far. Can you help?
