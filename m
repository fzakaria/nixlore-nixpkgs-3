From: "ericdallo" <ericdallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.draw-on-your-screen: init at 6
Date: Sat, 21 Mar 2020 00:50:27 +0000
Message-ID: <81073.rc395944369@nixpkgs.nixlore.dev>
In-Reply-To: <81073.rc395930096@nixpkgs.nixlore.dev>
References: <81073@nixpkgs.nixlore.dev> <81073.rc395930096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81073#discussion_r395944369
X-GitHub-Login: ericdallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/draw-on-your-screen/default.nix b/pkgs/desktops/gnome-3/extensions/draw-on-your-screen/default.nix
> @@ -0,0 +1,29 @@
> +{ stdenv, fetchgit, gettext, gnome3 }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "gnome-shell-extension-draw-on-your-screen";
> +  version = "6";

Done @veprbl
