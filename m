From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkscape: add scour as optional dependency
Date: Mon, 12 Nov 2018 20:32:51 +0000
Message-ID: <49903.rc232802346@nixpkgs.nixlore.dev>
In-Reply-To: <49903.rc232791666@nixpkgs.nixlore.dev>
References: <49903@nixpkgs.nixlore.dev> <49903.rc232791666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49903#discussion_r232802346
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/default.nix b/pkgs/applications/graphics/inkscape/default.nix
> @@ -3,10 +3,12 @@
>  , glibmm, libsigcxx, lcms, boost, gettext, makeWrapper
>  , gsl, python2, poppler, imagemagick, libwpg, librevenge
>  , libvisio, libcdr, libexif, potrace, cmake, hicolor-icon-theme
> +, scourSupport ? false

I haven't checked the closure size. How is Inkscape with optional dependencies? Are there a lot?
