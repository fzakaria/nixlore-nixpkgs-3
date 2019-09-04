From: "jonafato" <jonafato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.wsmatrix: new package
Date: Wed, 04 Sep 2019 23:27:56 +0000
Message-ID: <67876.rc321016147@nixpkgs.nixlore.dev>
In-Reply-To: <67876.patch.f6908f155b6f@nixpkgs.nixlore.dev>
References: <67876@nixpkgs.nixlore.dev> <67876.patch.f6908f155b6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67876#discussion_r321016147
X-GitHub-Login: jonafato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/wsmatrix.nix b/pkgs/desktops/gnome-3/extensions/wsmatrix.nix
> @@ -0,0 +1,35 @@
> +{ stdenv, fetchFromGitHub, glib }:
> +
> +stdenv.mkDerivation rec {
> +  name = "gnome-shell-wsmatrix-${version}";
> +  version = "9543a73df7bac9476f8adeba9d7a14fdacb57b7d";

Can you specify a release tag from https://github.com/mzur/gnome-shell-wsmatrix/releases as the version?
