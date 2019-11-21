From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Various GNOME leaf package updates
Date: Thu, 21 Nov 2019 00:00:34 +0000
Message-ID: <73790.rc348825480@nixpkgs.nixlore.dev>
In-Reply-To: <73790.rc348290286@nixpkgs.nixlore.dev>
References: <73790@nixpkgs.nixlore.dev> <73790.rc348290286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73790#discussion_r348825480
X-GitHub-Login: jtojnar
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

libgdprivate links against it.
