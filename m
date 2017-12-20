From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Orca: init 3.26.0
Date: Wed, 20 Dec 2017 02:25:44 +0000
Message-ID: <32866.rc157924965@nixpkgs.nixlore.dev>
In-Reply-To: <32866.patch.866c511a0afb@nixpkgs.nixlore.dev>
References: <32866@nixpkgs.nixlore.dev> <32866.patch.866c511a0afb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32866#discussion_r157924965
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/orca/default.nix b/pkgs/applications/misc/orca/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +      Technology Service Provider Interface (AT-SPI). That includes the GNOME
> +      Gtk+ toolkit, the Java platform's Swing toolkit, LibreOffice, Gecko, and
> +      WebKitGtk. AT-SPI support for the KDE Qt toolkit is being pursued.
> +      
> +      Needs `services.gnoom3.at-spi2-core.enable = true;` in `configuration.nix`.
> +    '';
> +    maintainers = gnome3.maintainers ++ [ berce ];
> +    license = licenses.lgpl2;

It should be `lgpl21` according to https://github.com/GNOME/orca/blob/ORCA_3_26_0/COPYING
