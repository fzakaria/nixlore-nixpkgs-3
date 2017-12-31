From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GDK_PIXBUF_MODULE_FILE should not be set in DE modules (KDE, Xfce)
Date: Sun, 31 Dec 2017 16:11:49 +0000
Message-ID: <33231.c354612000@nixpkgs.nixlore.dev>
In-Reply-To: <33231@nixpkgs.nixlore.dev>
References: <33231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33231#issuecomment-354612000
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I understand, currently SVG icons in GTK apps are broken in most environments, the only reason it might not be entirely obvious is that most themes and apps also package raster icons. It's not Xfce's or KDE's fault in any way, and icons would be as broken in, say, just bare Xmonad.

In that case I don't see any solution better than depending on librsvg in all GTK apps.
