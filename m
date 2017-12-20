From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Orca: init 3.26.0
Date: Wed, 20 Dec 2017 02:26:04 +0000
Message-ID: <32866.rc157925007@nixpkgs.nixlore.dev>
In-Reply-To: <32866.patch.866c511a0afb@nixpkgs.nixlore.dev>
References: <32866@nixpkgs.nixlore.dev> <32866.patch.866c511a0afb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32866#discussion_r157925007
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/orca/default.nix b/pkgs/applications/misc/orca/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +      A free, open source, flexible and extensible screen reader that provides
> +      access to the graphical desktop via speech and refreshable braille.
> +      It works with applications and toolkits that support the Assistive
> +      Technology Service Provider Interface (AT-SPI). That includes the GNOME
> +      Gtk+ toolkit, the Java platform's Swing toolkit, LibreOffice, Gecko, and
> +      WebKitGtk. AT-SPI support for the KDE Qt toolkit is being pursued.
> +      
> +      Needs `services.gnoom3.at-spi2-core.enable = true;` in `configuration.nix`.

`gnoom3` → `gnome3`
