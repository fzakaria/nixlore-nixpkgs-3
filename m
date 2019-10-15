From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gtk2 themes don't work in KDE unless gtk2 package is installed explicitly
Date: Tue, 15 Oct 2019 14:33:31 +0000
Message-ID: <69455.c542243385@nixpkgs.nixlore.dev>
In-Reply-To: <69455@nixpkgs.nixlore.dev>
References: <69455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69455#issuecomment-542243385
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see the same issue when using GIMP (also a GTK2 app) under Gnome3 in `nixos-20.03pre196586.b943338ea58`.

Installing `nixos.gtk2` package manually helps.
