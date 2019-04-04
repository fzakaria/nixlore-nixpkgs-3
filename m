From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tilingnome: init at 2019-01-18
Date: Thu, 04 Apr 2019 18:14:26 +0000
Message-ID: <58980.rc272304637@nixpkgs.nixlore.dev>
In-Reply-To: <58980.rc272302161@nixpkgs.nixlore.dev>
References: <58980@nixpkgs.nixlore.dev> <58980.rc272302161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58980#discussion_r272304637
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/tilingnome/default.nix b/pkgs/desktops/gnome-3/extensions/tilingnome/default.nix
> @@ -0,0 +1,33 @@
> +{ stdenv, fetchFromGitHub, glib }:
> +
> +stdenv.mkDerivation rec {
> +  name = "gnome-shell-extension-tilingnome-${version}";
> +  version = "2019-01-18";

This package does not have releases; there isn't much use in differentiating it from a stable release
