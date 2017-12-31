From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GDK_PIXBUF_MODULE_FILE should not be set in DE modules (KDE, Xfce)
Date: Sun, 31 Dec 2017 05:16:03 +0000
Message-ID: <33231.c354585876@nixpkgs.nixlore.dev>
In-Reply-To: <33231@nixpkgs.nixlore.dev>
References: <33231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33231#issuecomment-354585876
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll make a superficial fix, but I'm really not sure how to really resolve this. This environment variable isn't really specific to KDE or Xfce. Would it perhaps be a good idea to wrap all Gtk apps to have `GDK_PIXBUF_MODULE_FILE`?

/cc @jtojnar (GNOME), @ttuegel (KDE)
