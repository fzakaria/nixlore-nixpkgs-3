From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Various GNOME leaf package updates
Date: Wed, 20 Nov 2019 04:50:22 +0000
Message-ID: <73790.rc348290286@nixpkgs.nixlore.dev>
In-Reply-To: <73790.patch.4baf2775c683@nixpkgs.nixlore.dev>
References: <73790@nixpkgs.nixlore.dev> <73790.patch.4baf2775c683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73790#discussion_r348290286
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/apps/gnome-documents/default.nix b/pkgs/desktops/gnome-3/apps/gnome-documents/default.nix
> @@ -1,36 +1,86 @@
> [...]
> +    gsettings-desktop-schemas
> +    gdk-pixbuf
> +    gnome3.adwaita-icon-theme
> +    evince
> +    libsoup
> +    webkitgtk
> +    gjs
> +    gobject-introspection

gobject-introspection in buildInputs?
