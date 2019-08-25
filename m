From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qtstyleplugin-kvantum: use wrapQtAppsHook
Date: Sun, 25 Aug 2019 21:15:21 +0000
Message-ID: <66551.rc317415158@nixpkgs.nixlore.dev>
In-Reply-To: <66551@nixpkgs.nixlore.dev>
References: <66551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66551#discussion_r317415158
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qtstyleplugin-kvantum/default.nix.orig b/pkgs/development/libraries/qtstyleplugin-kvantum/default.nix.orig
> @@ -0,0 +1,32 @@
> +{ stdenv, fetchFromGitHub, qmake, qtbase, qtsvg, qtx11extras, kwindowsystem, libX11, libXext, qttools }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "qtstyleplugin-kvantum";
> +  version = "0.11.0";

Do you mind getting it to ``0.11.2``?
