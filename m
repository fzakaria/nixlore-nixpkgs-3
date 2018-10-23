From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lazarus: Unable to compile any program
Date: Tue, 23 Oct 2018 14:55:30 +0000
Message-ID: <48871.c432281384@nixpkgs.nixlore.dev>
In-Reply-To: <48871@nixpkgs.nixlore.dev>
References: <48871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48871#issuecomment-432281384
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Either I can't figure out how to properly install and setup `lazarus` or it's unable to compile even the default project. Here's the compile log:

Hm, now that I look at it, at some point I started just adding a few packages and never got around to writing a proper wrapper.

I think I add the following:
xorg.libX11  atk  cairo  gtk2  glib  gdk_pixbuf  pango
