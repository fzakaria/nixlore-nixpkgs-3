From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fractal panics at runtime
Date: Sat, 03 Aug 2019 14:42:54 +0000
Message-ID: <65843.c517929514@nixpkgs.nixlore.dev>
In-Reply-To: <65843@nixpkgs.nixlore.dev>
References: <65843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65843#issuecomment-517929514
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@colemickens This check was actually removed from gtk-rs
* https://github.com/gtk-rs/gtk/pull/822

And that's present in the 0.7.0 release which is used in the latest version of the application.
* https://gitlab.gnome.org/GNOME/fractal/blob/master/Cargo.lock#L1027

So this shouldn't be an issue for `fractal` anymore but we should still fix gtk and glib.
