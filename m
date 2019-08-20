From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome3.gnome-characters: correct entry point
Date: Tue, 20 Aug 2019 20:40:13 +0000
Message-ID: <67110.rc315892661@nixpkgs.nixlore.dev>
In-Reply-To: <67110.rc315885007@nixpkgs.nixlore.dev>
References: <67110@nixpkgs.nixlore.dev> <67110.rc315885007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67110#discussion_r315892661
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/apps/gnome-characters/default.nix b/pkgs/desktops/gnome-3/apps/gnome-characters/default.nix
> @@ -1,39 +1,80 @@
> [...]
> -    glib gtk3 gjs pango gsettings-desktop-schemas
> -    adwaita-icon-theme libunistring
> -    # typelib
> -    gnome-desktop
> -  ];
> -
> -  mesonFlags = [
> -    "-Ddbus_service_dir=${placeholder "out"}/share/dbus-1/services"

Yeah I forgot to mention that.
