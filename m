From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-tour: init at 0.0.1
Date: Sun, 23 Feb 2020 12:02:49 +0000
Message-ID: <80323.rc382997911@nixpkgs.nixlore.dev>
In-Reply-To: <80323.rc382952381@nixpkgs.nixlore.dev>
References: <80323@nixpkgs.nixlore.dev> <80323.rc382952381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80323#discussion_r382997911
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/gnome-tour/default.nix b/pkgs/desktops/gnome-3/core/gnome-tour/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +, ninja
> +, fetchFromGitLab
> +, pkgconfig
> +, gtk3
> +, glib
> +, gdk-pixbuf
> +, desktop-file-utils
> +, appstream-glib

Oooh, I forgot that `appstream-util` was in `dev`. So I assumed it had to have just been `appstream`. Will fix.
