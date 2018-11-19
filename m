From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Mon, 19 Nov 2018 08:53:25 +0000
Message-ID: <49742.rc234533646@nixpkgs.nixlore.dev>
In-Reply-To: <49742@nixpkgs.nixlore.dev>
References: <49742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49742#discussion_r234533646
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/default.nix b/pkgs/applications/graphics/inkscape/default.nix
> @@ -46,6 +46,8 @@ stdenv.mkDerivation rec {
>      libxml2 libxslt glib gtkmm2 glibmm libsigcxx lcms boost gettext
>      gsl poppler imagemagick libwpg librevenge
>      libvisio libcdr libexif potrace hicolor-icon-theme
> +
> +    python2Env perlPackages.perl

is perl's XMLParser needed as well?
