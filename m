From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.draw-on-your-screen: init at 6
Date: Sun, 15 Mar 2020 19:25:49 +0000
Message-ID: <81073.rc392704233@nixpkgs.nixlore.dev>
In-Reply-To: <81073.patch.3064aa7525a7@nixpkgs.nixlore.dev>
References: <81073@nixpkgs.nixlore.dev> <81073.patch.3064aa7525a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81073#discussion_r392704233
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/draw-on-your-screen/default.nix b/pkgs/desktops/gnome-3/extensions/draw-on-your-screen/default.nix
> @@ -0,0 +1,31 @@
> +{ stdenv, fetchgit, gettext, gnome3 }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "gnome-shell-extension-draw-on-your-screen";
> +  version = "5";

New version is now available.
