From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xdg/icons: match XCURSOR_PATH spec
Date: Wed, 18 Sep 2019 16:00:37 +0000
Message-ID: <69031.c532751784@nixpkgs.nixlore.dev>
In-Reply-To: <69031@nixpkgs.nixlore.dev>
References: <69031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69031#issuecomment-532751784
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the comment about GTK preferring `XDG_DATA_HOME/icons` refers to icon themes specifically. I did not notice anything like that for cursor themes during a brief look through the [GTK file](https://gitlab.gnome.org/GNOME/gtk/blob/3.24.11/gdk/x11/gdkcursor-x11.c#L475) – it just seems to let Xcursor handle that.
