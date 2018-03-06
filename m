From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Adding photoflow
Date: Tue, 06 Mar 2018 22:52:43 +0000
Message-ID: <35545.rc172688305@nixpkgs.nixlore.dev>
In-Reply-To: <35545.rc172684223@nixpkgs.nixlore.dev>
References: <35545@nixpkgs.nixlore.dev> <35545.rc172684223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35545#discussion_r172688305
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/photoflow/default.nix b/pkgs/applications/graphics/photoflow/default.nix
> @@ -0,0 +1,49 @@
> +{ stdenv, fetchFromGitHub, gettext, glib, libxml2, pkgconfig, swig, automake, gobjectIntrospection, cmake, ninja, libtiff, libjpeg, fftw, exiv2, lensfun, gtkmm2, libraw, lcms2, libexif, vips, expat, pcre, pugixml }:

Hmm, apparently it is not possible at the moment. I opened an issue https://github.com/aferrero2707/PhotoFlow/issues/175
