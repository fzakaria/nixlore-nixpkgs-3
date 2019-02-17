From: "KnairdA" <KnairdA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocs: init at 18.12.0
Date: Sun, 17 Feb 2019 18:58:04 +0000
Message-ID: <55584.rc257518064@nixpkgs.nixlore.dev>
In-Reply-To: <55584.rc257515935@nixpkgs.nixlore.dev>
References: <55584@nixpkgs.nixlore.dev> <55584.rc257515935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55584#discussion_r257518064
X-GitHub-Login: KnairdA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/rocs.nix b/pkgs/applications/kde/rocs.nix
> @@ -0,0 +1,25 @@
> +{
> +  stdenv, mkDerivation, makeWrapper, lib,
> +  extra-cmake-modules, boost,
> +  qtbase, qtscript, qtquickcontrols, qtwebkit, qtxmlpatterns, grantlee,
> +  kdoctools, karchive, kxmlgui, kcrash, kdeclarative, ktexteditor, kguiaddons
> +}:
> +
> +mkDerivation {

No reason - I based this derivation on another KDE application (I think it was Okular) where it was done this way.
