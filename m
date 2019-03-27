From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chafa: init at 1.0.1
Date: Wed, 27 Mar 2019 04:14:16 +0000
Message-ID: <58422.rc269400091@nixpkgs.nixlore.dev>
In-Reply-To: <58422.patch.f6d83c2ef9fd@nixpkgs.nixlore.dev>
References: <58422@nixpkgs.nixlore.dev> <58422.patch.f6d83c2ef9fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58422#discussion_r269400091
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/chafa/default.nix b/pkgs/tools/misc/chafa/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, fetchFromGitHub, makeWrapper, pkgconfig, gtk-doc, autoconf, automake, libtool, glib, imagemagick, which }:
> +
> +stdenv.mkDerivation rec{
> +  version = "1.0.1";
> +  name = "chafa-${version}";

Newly you can set `pname = "chafa"` and it will set `name` automatically
