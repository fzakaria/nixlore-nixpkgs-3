From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] inkscape: 0.92.5 -> 1.0
Date: Tue, 14 Apr 2020 10:04:09 +0000
Message-ID: <85169.rc408018077@nixpkgs.nixlore.dev>
In-Reply-To: <85169.rc407752661@nixpkgs.nixlore.dev>
References: <85169@nixpkgs.nixlore.dev> <85169.rc407752661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85169#discussion_r408018077
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/default.nix b/pkgs/applications/graphics/inkscape/default.nix
> @@ -1,76 +1,87 @@
> [...]
>    buildInputs = [
>      libXft libpng zlib popt boehmgc
> -    libxml2 libxslt glib gtkmm2 glibmm libsigcxx lcms boost gettext
> +    libxml2 libxslt glib glib-networking gtkmm3 glibmm libsigcxx lcms boost gettext
>      gsl poppler imagemagick libwpg librevenge
>      libvisio libcdr libexif potrace
> -
> +    double-conversion gdl libsoup

Done in b6870ea42b97a1e8c0dbedb72633424247a15f42
