From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.switcher: init at 26
Date: Sun, 05 Apr 2020 17:15:12 +0000
Message-ID: <81522.rc403730772@nixpkgs.nixlore.dev>
In-Reply-To: <81522.patch.824ebe0fb8b6@nixpkgs.nixlore.dev>
References: <81522@nixpkgs.nixlore.dev> <81522.patch.824ebe0fb8b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81522#discussion_r403730772
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/switcher/default.nix b/pkgs/desktops/gnome-3/extensions/switcher/default.nix
> @@ -0,0 +1,31 @@
> +{ stdenv, fetchFromGitHub, glib }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "gnome-shell-switcher";
> +  version = "26";

Upstream have released 28 which supports gnome-shell 3.36.
