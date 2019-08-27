From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appstream-glib: clean up dependencies
Date: Tue, 27 Aug 2019 20:17:50 +0000
Message-ID: <67584.c525465708@nixpkgs.nixlore.dev>
In-Reply-To: <67584@nixpkgs.nixlore.dev>
References: <67584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67584#issuecomment-525465708
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, apparently [`gdk_pixbuf_get_from_surface ()`](https://developer.gnome.org/gdk3/stable/gdk3-Pixbufs.html#gdk-pixbuf-get-from-surface) is actually a GDK function, not GDK-Pixbuf one.

Interesting naming, though it's still propagated. It does need to link against it right?
